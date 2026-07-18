package com.example.drawer

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.drawer/broadcast"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "getBatteryLevel") {
                    getBatteryLevel(result)
                } else if (call.method == "sendCustomBroadcast") {
                    val message = call.argument<String>("message") ?: ""
                    sendCustomBroadcast(message, result)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun getBatteryLevel(result: MethodChannel.Result) {
        val batteryReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                val level = intent.getIntExtra(BatteryManager.EXTRA_LEVEL, -1)
                val scale = intent.getIntExtra(BatteryManager.EXTRA_SCALE, -1)
                val batteryPct = if (level >= 0 && scale > 0) (level * 100) / scale else -1
                result.success(batteryPct)
                context.unregisterReceiver(this)
            }
        }
        val filter = IntentFilter(Intent.ACTION_BATTERY_CHANGED)
        registerReceiver(batteryReceiver, filter)
    }

    private fun sendCustomBroadcast(message: String, result: MethodChannel.Result) {
        val CUSTOM_ACTION = "com.example.drawer.CUSTOM_BROADCAST"

        val customReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                val received = intent.getStringExtra("message") ?: ""
                result.success(received)
                context.unregisterReceiver(this)
            }
        }

        ContextCompat.registerReceiver(
            this,
            customReceiver,
            IntentFilter(CUSTOM_ACTION),
            ContextCompat.RECEIVER_NOT_EXPORTED
        )

        val intent = Intent(CUSTOM_ACTION)
        intent.putExtra("message", message)
        intent.setPackage(packageName)
        sendBroadcast(intent)
    }
}