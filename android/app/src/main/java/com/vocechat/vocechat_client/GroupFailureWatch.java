package com.vocechat.vocechat_client;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.NetworkInfo;
import android.net.wifi.p2p.WifiP2pManager;
import android.os.Build;
import android.util.Log;

/** Subscribe for the lifetime of one outgoing negotiation. All callbacks run on main. */
final class GroupFailureWatch {
    interface Failure { void report(String reason, boolean allowFallback); }

    static Runnable start(Context app, WifiP2pManager manager, Failure failure) {
        if (Build.VERSION.SDK_INT >= 35) {
            try { return Api35.start(app, manager, failure); }
            catch (RuntimeException e) { Log.d("VoceDirect", "Using connection broadcasts", e); }
        }
        BroadcastReceiver receiver = new BroadcastReceiver() {
            public void onReceive(Context context, Intent intent) {
                if (isInitialStickyBroadcast()) return;
                if (WifiP2pManager.WIFI_P2P_STATE_CHANGED_ACTION.equals(intent.getAction())) {
                    if (intent.getIntExtra(WifiP2pManager.EXTRA_WIFI_STATE, -1) == WifiP2pManager.WIFI_P2P_STATE_DISABLED)
                        failure.report("Wi-Fi 直连已关闭", true);
                    return;
                }
                NetworkInfo network = intent.getParcelableExtra(WifiP2pManager.EXTRA_NETWORK_INFO);
                if (network != null && network.getDetailedState() == NetworkInfo.DetailedState.FAILED)
                    failure.report("未收到对方的直连确认", false);
            }
        };
        IntentFilter filter = new IntentFilter(WifiP2pManager.WIFI_P2P_CONNECTION_CHANGED_ACTION);
        filter.addAction(WifiP2pManager.WIFI_P2P_STATE_CHANGED_ACTION);
        app.registerReceiver(receiver, filter);
        return () -> app.unregisterReceiver(receiver);
    }

    private static final class Api35 {
        static Runnable start(Context app, WifiP2pManager manager, Failure failure) {
            WifiP2pManager.WifiP2pListener listener = new WifiP2pManager.WifiP2pListener() {
                public void onGroupCreationFailed(int reason) {
                    Log.i("VoceDirect", "System group creation failure: " + reason);
                    String message = reason == WifiP2pManager.GROUP_CREATION_FAILURE_REASON_USER_REJECTED
                            ? "直连邀请已被拒绝" : "未收到对方的直连确认";
                    // Android can expose a remote refusal as a generic invitation failure.
                    failure.report(message, false);
                }
                public void onGroupNegotiationRejectedByUser() { failure.report("直连邀请已被拒绝", false); }
                public void onP2pStateChanged(int state) {
                    if (state == WifiP2pManager.WIFI_P2P_STATE_DISABLED) failure.report("Wi-Fi 直连已关闭", true);
                }
            };
            manager.registerWifiP2pListener(app.getMainExecutor(), listener);
            return () -> manager.unregisterWifiP2pListener(listener);
        }
    }
}
