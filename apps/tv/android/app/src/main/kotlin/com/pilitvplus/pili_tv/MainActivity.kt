package com.pilitvplus.pili_tv

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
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

        // Self-update only needs one runtime decision: whether the system
        // currently allows this app to install an APK. Android 8+ gates it
        // behind the "install unknown apps" switch, which must be changed by
        // the user in Settings — there is no runtime prompt for it.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, UPDATE_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    // Release builds are split per ABI (32-bit TV boxes are
                    // common); the updater must download the matching APK.
                    "abi" -> result.success(
                        Build.SUPPORTED_ABIS.firstOrNull() ?: Build.CPU_ABI
                    )

                    "canInstallApk" -> result.success(
                        Build.VERSION.SDK_INT < Build.VERSION_CODES.O ||
                            packageManager.canRequestPackageInstalls()
                    )

                    "openInstallSettings" -> {
                        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            Intent(
                                Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                Uri.parse("package:$packageName")
                            )
                        } else {
                            Intent(Settings.ACTION_SECURITY_SETTINGS)
                        }
                        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        try {
                            startActivity(intent)
                            result.success(true)
                        } catch (error: Exception) {
                            result.success(false)
                        }
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private companion object {
        const val DEVICE_CHANNEL = "pili_tv/device"
        const val UPDATE_CHANNEL = "pili_tv/update"
        const val BYTES_PER_MB = 1024L * 1024L
    }
}
