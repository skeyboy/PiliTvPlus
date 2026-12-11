package com.pilitvplus.pili_tv

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Keep the TV screen awake while this app is visible.
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }

    /**
     * Exposes the memory class to Dart (`TvPlatform`), which sizes the image
     * cache and the decode budget from it. TV boxes range from 1 GB to 4 GB,
     * so a compile-time constant would either waste memory on the big ones or
     * run out on the small ones.
     */
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, DEVICE_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method != "info") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                try {
                    val manager =
                        getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
                    val memory = ActivityManager.MemoryInfo()
                    manager.getMemoryInfo(memory)
                    result.success(
                        mapOf(
                            "totalRamMb" to (memory.totalMem / BYTES_PER_MB).toInt(),
                            "memoryClassMb" to manager.memoryClass,
                            "isLowRamDevice" to manager.isLowRamDevice,
                            "sdkInt" to Build.VERSION.SDK_INT,
                        )
                    )
                } catch (error: Exception) {
                    result.error("device_info_failed", error.message, null)
                }
            }
    }

    private companion object {
        const val DEVICE_CHANNEL = "pili_tv/device"
        const val BYTES_PER_MB = 1024L * 1024L
    }
}
