package com.example.security_screen_app

import android.os.Build
import android.util.Log
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private val channel = "screen.security"
    private lateinit var methodChannel: MethodChannel

    private val screenCaptureCallback = ScreenCaptureCallback {
        onScreenCaptured()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        methodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channel
        )

        methodChannel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "secureModeOn" -> {
                        window.setFlags(
                            WindowManager.LayoutParams.FLAG_SECURE,
                            WindowManager.LayoutParams.FLAG_SECURE
                        )
                        result.success(null)
                    }
                    "secureModeOff" -> {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
        }

            
    }

    override fun onStart() {
        super.onStart()

        if (Build.VERSION.SDK_INT >= 34) {
            registerScreenCaptureCallback(mainExecutor, screenCaptureCallback)
        }
    }

    override fun onStop() {
        super.onStop()

        if (Build.VERSION.SDK_INT >= 34) {
            unregisterScreenCaptureCallback(screenCaptureCallback)
        }
    }

    private fun onScreenCaptured() {
        Log.e("SCREENSHOT", "CAPTURA DETECTADA 🚨")
        methodChannel.invokeMethod("onScreenshot", null)
    }
}
