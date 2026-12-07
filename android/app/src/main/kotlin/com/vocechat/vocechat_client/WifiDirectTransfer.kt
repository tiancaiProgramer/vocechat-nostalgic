package com.vocechat.vocechat_client

import android.content.Context
import android.content.pm.PackageManager
import android.net.wifi.p2p.WifiP2pConfig
import android.net.wifi.p2p.WifiP2pManager
import android.net.wifi.p2p.nsd.WifiP2pDnsSdServiceInfo
import android.net.wifi.p2p.nsd.WifiP2pDnsSdServiceRequest
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** DNS-SD exposes only devices currently offering the VoceChat transfer protocol. */
internal class WifiDirectTransfer(private val context: Context, messenger: BinaryMessenger) {
    private val bridge = MethodChannel(messenger, "chat.voce/wifi_direct")
    private val manager = context.getSystemService(Context.WIFI_P2P_SERVICE) as? WifiP2pManager
    private val handler = Handler(Looper.getMainLooper())
    private var session: WifiP2pManager.Channel? = null
    private var visible = false
    private var invited = false
    private var route: Map<String, Any?>? = null
    private var connecting: MethodChannel.Result? = null
    private var target: String? = null
    private var cleanupWatch: Runnable? = null
    private val deadline = Runnable { finishConnection(if (invited) "unconfirmed" else "unavailable") }
    private var checkingGroup = false
    private var ownsInvitation = false
    private var scans = 0
    private data class Peer(val address: String, val name: String, val seen: Long)
    private val peers = mutableMapOf<String, Peer>()

    init {
        bridge.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "sdk" -> result.success(if (context.packageManager.hasSystemFeature(PackageManager.FEATURE_WIFI_DIRECT)) Build.VERSION.SDK_INT else 0)
                    "start" -> {
                        start(call.argument<String>("id")!!, call.argument<String>("name")!!, result)
                    }
                    "visible" -> {
                        visible = call.arguments == true
                        if (visible) scans = 0
                        result.success(null)
                    }
                    "connect" -> {
                        val peer = peers[call.arguments as? String]
                        val c = session
                        if (c == null || peer == null || manager == null || connecting != null) result.error("unavailable", null, null)
                        else {
                            connecting = result
                            target = peer.address
                            handler.postDelayed(deadline, 10000)
                            findPeer(c, peer.address, result, 0)
                        }
                    }
                    "cancel" -> { finishConnection("unconfirmed"); result.success(null) }
                    "stop" -> { stop(); result.success(null) }
                    else -> result.notImplemented()
                }
            } catch (_: RuntimeException) { result.error("unavailable", null, null) }
        }
    }

    private fun finishConnection(error: String?) {
        val reply = connecting ?: return
        connecting = null
        target = null
        handler.removeCallbacks(deadline)
        try { cleanupWatch?.run() } catch (_: RuntimeException) {}
        cleanupWatch = null
        if (error != null && invited) {
            try { session?.let { manager?.cancelConnect(it, null) } } catch (_: RuntimeException) {}
            invited = false
        }
        if (error == null && invited) ownsInvitation = true
        invited = false
        if (error == null) reply.success(null) else reply.error(error, null, null)
    }

    private fun findPeer(c: WifiP2pManager.Channel, mac: String, reply: MethodChannel.Result, attempt: Int) {
        if (connecting !== reply || session !== c) return
        val m = manager ?: return finishConnection("unavailable")
        fun refresh() {
            try { m.discoverPeers(c, null) } catch (_: RuntimeException) {}
            handler.postDelayed({ findPeer(c, mac, reply, attempt + 1) }, 1200)
        }
        try {
            m.requestPeers(c) { devices ->
                if (connecting !== reply) return@requestPeers
                if (devices.deviceList.none { it.deviceAddress.equals(mac, true) }) {
                    refresh()
                    return@requestPeers
                }
                try {
                    cleanupWatch = GroupFailureWatch.start(context, m) { reason, fallback ->
                        if (connecting === reply) {
                            android.util.Log.i("VoceDirect", reason)
                            finishConnection(if (fallback) "unavailable" else "unconfirmed")
                        }
                    }
                    m.connect(c, WifiP2pConfig().apply { deviceAddress = mac }, listener({
                        if (connecting === reply) {
                            invited = true
                            handler.removeCallbacks(deadline)
                            handler.postDelayed(deadline, 30000)
                        }
                    }, {
                        if (connecting === reply) {
                            cleanupWatch?.run()
                            cleanupWatch = null
                            if (attempt < 2) refresh() else finishConnection("unavailable")
                        }
                    }))
                } catch (_: RuntimeException) { finishConnection("unavailable") }
            }
        } catch (_: RuntimeException) { finishConnection("unavailable") }
    }

    private fun updateRoute(value: Map<String, Any?>?) {
        if (route != value) {
            android.util.Log.i("VoceDirect", "group route: ${value?.get("source")}/${value?.get("prefix")} owner=${value?.get("owner")}")
            route = value
            bridge.invokeMethod("route", value)
        }
    }

    private fun inspectGroup(c: WifiP2pManager.Channel) {
        val m = manager ?: return
        if (checkingGroup) return
        checkingGroup = true
        m.requestConnectionInfo(c) { info ->
            if (session !== c) return@requestConnectionInfo
            if (!info.groupFormed) {
                checkingGroup = false
                ownsInvitation = false
                updateRoute(null)
                return@requestConnectionInfo
            }
            m.requestGroupInfo(c) { group ->
                if (session !== c) return@requestGroupInfo
                checkingGroup = false
                val ip = try {
                    group?.getInterface()?.let { java.net.NetworkInterface.getByName(it) }
                        ?.interfaceAddresses?.firstOrNull { it.address is java.net.Inet4Address &&
                            (!info.isGroupOwner || it.address == info.groupOwnerAddress) }
                } catch (_: java.net.SocketException) { null }
                if (ip == null || group == null) { updateRoute(null); return@requestGroupInfo }
                updateRoute(mapOf("source" to ip.address.hostAddress, "prefix" to ip.networkPrefixLength.toInt(),
                    "owner" to if (info.isGroupOwner) null else info.groupOwnerAddress?.hostAddress))
                val mac = target
                if (mac != null && (group.owner?.deviceAddress.equals(mac, true) ||
                    group.clientList.any { it.deviceAddress.equals(mac, true) })) finishConnection(null)
            }
        }
    }

    private fun listener(ok: () -> Unit, fail: (Int) -> Unit) = object : WifiP2pManager.ActionListener {
        override fun onSuccess() = ok()
        override fun onFailure(reason: Int) = fail(reason)
    }

    private fun start(id: String, name: String, result: MethodChannel.Result) {
        stop()
        val m = manager ?: return result.error("unsupported", null, null)
        val c = m.initialize(context, Looper.getMainLooper()) { stop() }
            ?: return result.error("unavailable", null, null)
        session = c
        visible = true
        val type = "_vocetransfer._tcp"
        val info = WifiP2pDnsSdServiceInfo.newInstance("vocechat", type, mapOf("id" to id, "name" to name.take(48)))
        m.setDnsSdResponseListeners(c, { _, _, _ -> }, { domain, record, device ->
            val fp = record["id"].orEmpty()
            if (session === c && visible && domain.trimEnd('.').equals("vocechat.$type.local", true) &&
                fp != id && fp.matches(Regex("[0-9a-f]{64}")) && (peers.containsKey(fp) || peers.size < 64)) {
                peers[fp] = Peer(device.deviceAddress, record["name"].orEmpty(), android.os.SystemClock.elapsedRealtime())
                publish()
            }
        })
        fun failed(reason: Int) {
            if (session === c) stop()
            result.error("unavailable", reason.toString(), null)
        }
        m.addLocalService(c, info, listener({
            if (session !== c) { result.error("closed", null, null); return@listener }
            try {
                m.addServiceRequest(c, WifiP2pDnsSdServiceRequest.newInstance(), listener({
                    if (session === c) handler.post(tick)
                    result.success(null)
                }, ::failed))
            } catch (_: RuntimeException) { failed(-1) }
        }, ::failed))
    }

    private fun publish() = bridge.invokeMethod("peers", peers.mapValues { it.value.name })

    private val tick = object : Runnable {
        override fun run() {
            val c = session ?: return
            try {
                if (visible) {
                    val cutoff = android.os.SystemClock.elapsedRealtime() - 90000
                    if (peers.entries.removeAll { it.value.seen < cutoff }) publish()
                    if (scans++ % 10 == 0 && connecting == null) manager?.discoverServices(c, null)
                    inspectGroup(c)
                }
            } catch (_: RuntimeException) { /* Permission or Wi-Fi state can change while open. */ }
            handler.postDelayed(this, 2000)
        }
    }

    fun stop() {
        val c = session ?: return
        finishConnection("unconfirmed")
        session = null
        handler.removeCallbacksAndMessages(null)
        try {
            manager?.clearLocalServices(c, null)
            manager?.clearServiceRequests(c, null)
            manager?.stopPeerDiscovery(c, null)
            if (ownsInvitation) {
                manager?.removeGroup(c, null)
            }
        } catch (_: RuntimeException) { }
        if (Build.VERSION.SDK_INT >= 27) c.close()
        checkingGroup = false
        updateRoute(null)
        invited = false
        ownsInvitation = false
        scans = 0
        peers.clear()
        publish()

    }

    fun dispose() { stop(); bridge.setMethodCallHandler(null) }
}
