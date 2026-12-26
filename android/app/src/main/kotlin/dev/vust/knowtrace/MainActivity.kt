package dev.vust.knowtrace

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/** 只在小米设备接入安全键盘交接，低版本系统无需加载窗口控制器接口。 */
class MainActivity : FlutterActivity() {
    private var cancelLoginIme: (() -> Unit)? = null
    private var channel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R ||
            !Build.MANUFACTURER.equals("Xiaomi", ignoreCase = true)
        ) return

        val ime = LoginImeSwitch(window)
        cancelLoginIme = ime::cancel
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "knowtrace/login-ime")
        channel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "switch" -> ime.watch()
                "cancel" -> ime.cancel()
                else -> return@setMethodCallHandler result.notImplemented()
            }
            result.success(null)
        }
    }

    /** 窗口被其他页面或系统对话框覆盖时，不再替原输入框请求键盘。 */
    override fun onWindowFocusChanged(hasFocus: Boolean) {
        if (!hasFocus) cancelLoginIme?.invoke()
        super.onWindowFocusChanged(hasFocus)
    }

    override fun onPause() {
        cancelLoginIme?.invoke()
        super.onPause()
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        channel?.setMethodCallHandler(null)
        channel = null
        cancelLoginIme?.invoke()
        cancelLoginIme = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
