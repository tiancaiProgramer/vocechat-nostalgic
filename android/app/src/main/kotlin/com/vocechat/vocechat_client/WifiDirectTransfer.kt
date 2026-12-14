package com.vocechat.vocechat_client

import android.content.Context
import android.content.pm.PackageManager
import android.net.wifi.WpsInfo
import android.net.wifi.p2p.WifiP2pConfig
import android.net.wifi.p2p.WifiP2pManager
import android.net.wifi.p2p.nsd.WifiP2pDnsSdServiceInfo
import android.net.wifi.p2p.nsd.WifiP2pDnsSdServiceRequest
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

// MIX Fold 3 and Xiaomi 15 can stall in provision discovery before an
// invitation reaches the receiver. Keep the workaround specific to these devices.
internal fun prefersTemporaryOwner(sdk: Int, device: String): Boolean =
    sdk >= 29 && (device.equals("babylon", true) || device.equals("dada", true))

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
    private var temporaryGroup: String? = null
    private var ownerReady: (() -> Unit)? = null
    private val preferOwner = prefersTemporaryOwner(Build.VERSION.SDK_INT, Build.DEVICE)
    private var discoveryReady = false
    private var nextScanAt = 0L
    private var groupWatch: Runnable? = null
    private var negotiatingUntil = 0L
    private data class Peer(val address: String, val name: String, val stamp: String?, val seen: Long)
    private val peers = mutableMapOf<String, Peer>()

    init {
        bridge.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "sdk" -> result.success(if (context.packageManager.hasSystemFeature(PackageManager.FEATURE_WIFI_DIRECT)) Build.VERSION.SDK_INT else 0)
                    "start" -> {
                        start(call.argument<String>("id")!!, call.argument<String>("name")!!, call.argument<Boolean>("visible") ?: true, call.argument<String>("stamp"), result)
                    }
                    "visible" -> {
                        val show = call.arguments == true
                        if (show && !visible) {
                            nextScanAt = 0L
                            if (discoveryReady) wakeDiscovery()
                        }
                        visible = show
                        result.success(null)
                    }
                    "connect" -> {
                        val peer = peers[call.arguments as? String]
                        val c = session
                        if (c == null || peer == null || manager == null || connecting != null) result.error("unavailable", null, null)
                        else {
                            connecting = result
                            target = peer.address
                            handler.postDelayed(deadline, if (preferOwner) 18_000L else 10_000L)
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
        ownerReady = null
        target = null
        handler.removeCallbacks(deadline)
        try { cleanupWatch?.run() } catch (_: RuntimeException) {}
        cleanupWatch = null
        if (error != null && invited) {
            try { session?.let { manager?.cancelConnect(it, null) } } catch (_: RuntimeException) {}
            invited = false
        }
        if (error != null) releaseTemporaryGroup()
        if (error == null && invited) ownsInvitation = true
        invited = false
        android.util.Log.i("VoceDirect", "Connection result: ${error ?: "ready"}")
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
                    // Stop our service scan before negotiating. In particular, do not let a
                    // fresh DNS-SD round interrupt the peer's system confirmation dialog.
                    m.stopPeerDiscovery(c, null)
                    if (Build.VERSION.SDK_INT >= 29 && preferOwner && route == null) {
                        prepareOwner(m, c, mac, reply)
                    } else {
                        invite(m, c, mac, reply) {
                            cleanupWatch?.run()
                            cleanupWatch = null
                            if (attempt < 2) refresh() else finishConnection("unavailable")
                        }
                    }
                } catch (_: RuntimeException) { finishConnection("unavailable") }
            }
        } catch (_: RuntimeException) { finishConnection("unavailable") }
    }

    private fun invite(m: WifiP2pManager, c: WifiP2pManager.Channel, mac: String,
                       reply: MethodChannel.Result, failed: () -> Unit) {
        if (connecting !== reply || session !== c) return
        try {
            val config = WifiP2pConfig().apply {
                deviceAddress = mac
                wps.setup = WpsInfo.PBC
            }
            android.util.Log.i("VoceDirect", "Inviting peer, temporary owner=" + (temporaryGroup != null))
            m.connect(c, config, listener({
                if (connecting === reply) {
                    invited = true
                    handler.removeCallbacks(deadline)
                    handler.postDelayed(deadline, 45_000L)
                }
            }, { code ->
                android.util.Log.i("VoceDirect", "Invitation unavailable: $code")
                if (connecting === reply) failed()
            }))
        } catch (_: RuntimeException) { finishConnection("unavailable") }
    }

    // Invite the selected peer from a non-persistent group.
    @android.annotation.TargetApi(29)
    private fun prepareOwner(m: WifiP2pManager, c: WifiP2pManager.Channel, mac: String,
                             reply: MethodChannel.Result) {
        val name = "DIRECT-" + java.util.UUID.randomUUID().toString().take(8) + "-VC"
        val config = WifiP2pConfig.Builder().setNetworkName(name)
            .setPassphrase(java.util.UUID.randomUUID().toString())
            .enablePersistentMode(false).build()
        // On this firmware creating the group clears the supplicant peer table.
        // Wait for the same device to reappear; never choose a peer by its name.
        var failures = 0
        fun rediscover(attempt: Int) {
            if (connecting !== reply || session !== c) return
            try {
                if (attempt % 16 == 0) m.discoverPeers(c, null)
                m.requestPeers(c) { devices ->
                    if (connecting !== reply || session !== c) return@requestPeers
                    fun retry() = handler.postDelayed({ rediscover(attempt + 1) }, 500)
                    if (devices.deviceList.any { it.deviceAddress.equals(mac, true) }) {
                        invite(m, c, mac, reply) {
                            if (++failures < 3) retry() else finishConnection("unavailable")
                        }
                    } else retry()
                }
            } catch (_: RuntimeException) { finishConnection("unavailable") }
        }
        m.createGroup(c, config, listener({
            if (connecting === reply && session === c) {
                temporaryGroup = name
                // Group metadata alone is available too early. Wait for inspectGroup
                // to confirm ownership and a usable address before scanning.
                ownerReady = { rediscover(0) }
                wakeDiscovery()
            }
        }, { if (connecting === reply) finishConnection("unavailable") }))
    }

    private fun releaseTemporaryGroup() {
        val name = temporaryGroup ?: return
        temporaryGroup = null
        val c = session ?: return
        val m = manager ?: return
        try {
            m.requestGroupInfo(c) { group ->
                if (session === c && group?.isGroupOwner == true && group.networkName == name) {
                    try { m.removeGroup(c, null) } catch (_: RuntimeException) {}
                }
            }
        } catch (_: RuntimeException) {}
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
                if (connecting == null) temporaryGroup = null
                updateRoute(null)
                return@requestConnectionInfo
            }
            m.requestGroupInfo(c) { group ->
                if (session !== c) return@requestGroupInfo
                checkingGroup = false
                if (group != null && temporaryGroup != null && group.networkName != temporaryGroup) {
                    temporaryGroup = null
                    ownsInvitation = false
                    finishConnection("unavailable")
                    return@requestGroupInfo
                }
                val ip = try {
                    group?.getInterface()?.let { java.net.NetworkInterface.getByName(it) }
                        ?.interfaceAddresses?.firstOrNull { it.address is java.net.Inet4Address &&
                            (!info.isGroupOwner || it.address == info.groupOwnerAddress) }
                } catch (_: java.net.SocketException) { null }
                if (ip == null || group == null) { updateRoute(null); return@requestGroupInfo }
                updateRoute(mapOf("source" to ip.address.hostAddress, "prefix" to ip.networkPrefixLength.toInt(),
                    "owner" to if (info.isGroupOwner) null else info.groupOwnerAddress?.hostAddress))
                if (info.isGroupOwner && temporaryGroup == group.networkName) {
                    val ready = ownerReady
                    ownerReady = null
                    ready?.invoke()
                }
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

    private fun start(id: String, name: String, initiallyVisible: Boolean, stamp: String?, result: MethodChannel.Result) {
        stop()
        val m = manager ?: return result.error("unsupported", null, null)
        // A disconnect from a previously closed channel must not stop its replacement.
        var opened: WifiP2pManager.Channel? = null
        val c = m.initialize(context, Looper.getMainLooper()) { if (session === opened) stop() }
            ?: return result.error("unavailable", null, null)
        opened = c
        session = c
        if (Build.VERSION.SDK_INT >= 35) {
            groupWatch = GroupFailureWatch.observeNegotiation(context, m) { creating ->
                if (session === c) {
                    negotiatingUntil = if (creating) android.os.SystemClock.elapsedRealtime() + 55_000L else 0L
                    if (!creating && discoveryReady) wakeDiscovery()
                }
            }
        }
        visible = initiallyVisible
        val type = "_vocetransfer._tcp"
        val txt = mutableMapOf("id" to id, "name" to name.take(48))
        if (stamp != null) txt["stamp"] = stamp
        val info = WifiP2pDnsSdServiceInfo.newInstance("vocechat", type, txt)
        m.setDnsSdResponseListeners(c, { _, _, _ -> }, { domain, record, device ->
            val fp = record["id"].orEmpty()
            if (session === c && visible && domain.trimEnd('.').equals("vocechat.$type.local", true) &&
                fp != id && fp.matches(Regex("[0-9a-f]{64}")) && (peers.containsKey(fp) || peers.size < 64)) {
                peers[fp] = Peer(device.deviceAddress, record["name"].orEmpty(), record["stamp"], android.os.SystemClock.elapsedRealtime())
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
                    if (session === c) {
                        discoveryReady = true
                        wakeDiscovery()
                    }
                    result.success(null)
                }, ::failed))
            } catch (_: RuntimeException) { failed(-1) }
        }, ::failed))
    }

    private fun publish() = bridge.invokeMethod("peers", peers.mapValues {
        mapOf("name" to it.value.name, "stamp" to it.value.stamp)
    })

    private fun wakeDiscovery() {
        handler.removeCallbacks(tick)
        handler.post(tick)
    }

    private val tick = object : Runnable {
        override fun run() {
            val c = session ?: return
            try {
                // System dialogs can pause the Activity while negotiation continues.
                if (visible || connecting != null) inspectGroup(c)
                if (visible) {
                    val now = android.os.SystemClock.elapsedRealtime()
                    val cutoff = now - 90000
                    if (peers.entries.removeAll { it.value.seen < cutoff }) publish()
                    if (connecting == null && route == null && now >= negotiatingUntil && now >= nextScanAt) {
                        nextScanAt = now + 14_000L
                        manager?.discoverServices(c, null)
                    }
                }
            } catch (_: RuntimeException) { /* Permission or Wi-Fi state can change while open. */ }
            handler.postDelayed(this, 2000)
        }
    }

    fun stop() {
        val c = session ?: return
        val removeOwnedGroup = ownsInvitation || temporaryGroup != null
        temporaryGroup = null
        finishConnection("unconfirmed")
        session = null
        try { groupWatch?.run() } catch (_: RuntimeException) {}
        groupWatch = null
        negotiatingUntil = 0L
        handler.removeCallbacksAndMessages(null)
        try {
            manager?.clearLocalServices(c, null)
            manager?.clearServiceRequests(c, null)
            manager?.stopPeerDiscovery(c, null)
            if (removeOwnedGroup) {
                manager?.removeGroup(c, null)
            }
        } catch (_: RuntimeException) { }
        if (Build.VERSION.SDK_INT >= 27) c.close()
        checkingGroup = false
        updateRoute(null)
        invited = false
        ownsInvitation = false
        discoveryReady = false
        nextScanAt = 0L
        peers.clear()
        publish()

    }

    fun dispose() { stop(); bridge.setMethodCallHandler(null) }
}
