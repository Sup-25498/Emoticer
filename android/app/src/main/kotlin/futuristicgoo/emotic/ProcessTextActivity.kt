package sup.emotic

import android.app.Activity
import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterActivityLaunchConfigs
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Emoticon Bottom Sheet Activity
class EmoticonActivity : FlutterActivity() {
    // Directs to transparent route
    override fun getInitialRoute(): String = "/transparent"
    override fun getBackgroundMode(): FlutterActivityLaunchConfigs.BackgroundMode = FlutterActivityLaunchConfigs.BackgroundMode.transparent
    override fun configureFlutterEngine(e: FlutterEngine) {
        super.configureFlutterEngine(e)
        setup(e, "emoticon")
    }
}

// Fancy Text Bottom Sheet Activity
class FancyTextActivity : FlutterActivity() {
    // Same note.. Directs to transparent route
    override fun getInitialRoute(): String = "/transparent"
    override fun getBackgroundMode(): FlutterActivityLaunchConfigs.BackgroundMode = FlutterActivityLaunchConfigs.BackgroundMode.transparent
    override fun configureFlutterEngine(e: FlutterEngine) {
        super.configureFlutterEngine(e)
        setup(e, "fancy")
    }
}

// ProcessTextActivity's channel from kotlin to dart; for work correctly
private fun FlutterActivity.setup(e: FlutterEngine, mode: String) {
    val channel = MethodChannel(e.dartExecutor.binaryMessenger, "process_text")
    channel.setMethodCallHandler { call, result ->
        if (call.method == "returnProcessedText") {
            val newApplyText = call.arguments as? String
            setResult(Activity.RESULT_OK, Intent().apply {
            // No Changes on the selected text unless newApplyText..
                putExtra(
                    Intent.EXTRA_PROCESS_TEXT,
                    if (newApplyText.isNullOrEmpty())
                        intent?.getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT)
                        ?.toString() ?: ""
                    else
                        newApplyText
                )
            })
            finish()
            result.success(true)
        } else if (call.method == "openFullApp") {
          window.setBackgroundDrawable(
                android.graphics.drawable.ColorDrawable(
                    resources.getColor(android.R.attr.colorBackground)
                )
            )
            result.success(true)
        }
    }
    val text = intent
        ?.getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT)
        ?.toString()
    if (text != null) {
        channel.invokeMethod(
            "processText",
            mapOf("text" to text, "mode" to mode)
        )
    }
}
