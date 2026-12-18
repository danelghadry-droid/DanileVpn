package com.danivpn.app

import android.app.Activity
import android.content.Intent
import android.net.VpnService
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val channelName = "com.danivpn.app/vpn"
    private val vpnRequestCode = 1001
    private var pendingVpnResult: MethodChannel.Result? = null
    private var isConnectedState: Boolean = false
    private var activeConfig: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "prepareVpn" -> {
                        val intent = VpnService.prepare(this)
                        if (intent != null) {
                            pendingVpnResult = result
                            startActivityForResult(intent, vpnRequestCode)
                        } else {
                            result.success(true)
                        }
                    }

                    "startVpn" -> {
                        val config = call.argument<String>("config") ?: ""
                        val prepareIntent = VpnService.prepare(this)
                        if (prepareIntent != null) {
                            activeConfig = config
                            pendingVpnResult = result
                            startActivityForResult(prepareIntent, vpnRequestCode)
                        } else {
                            startTunnelService(config)
                            result.success(true)
                        }
                    }

                    "stopVpn" -> {
                        stopTunnelService()
                        result.success(true)
                    }

                    "getStatus" -> {
                        result.success(
                            mapOf(
                                "connected" to isConnectedState,
                                "config" to (activeConfig ?: ""),
                                "sdkInt" to Build.VERSION.SDK_INT
                            )
                        )
                    }

                    else -> result.notImplemented()
                }
            }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == vpnRequestCode) {
            val granted = resultCode == Activity.RESULT_OK
            if (granted) {
                startTunnelService(activeConfig ?: "")
            }
            pendingVpnResult?.success(granted)
            pendingVpnResult = null
        }
    }

    private fun startTunnelService(config: String) {
        activeConfig = config
        isConnectedState = true
        // TODO: در این بخش سرویس واقعی VpnService / tun2socks / Xray یا WireGuard را استارت بده
    }

    private fun stopTunnelService() {
        isConnectedState = false
        // TODO: در این بخش سرویس VPN را متوقف و پاکسازی کن
    }
}
