package com.example.flutter_madc01

import android.content.res.Configuration
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.example.recursos/android"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                // Obtiene los recursos XML según el escenario solicitado usando el motor nativo de Android
                "obtenerRecursoNativo" -> {
                    val isLandscape = call.argument<Boolean>("isLandscape") ?: false
                    val isEnglish = call.argument<Boolean>("isEnglish") ?: false

                    val config = Configuration(resources.configuration)
                    config.setLocale(if (isEnglish) Locale.forLanguageTag("en") else Locale.forLanguageTag("es"))
                    config.orientation = if (isLandscape) Configuration.ORIENTATION_LANDSCAPE else Configuration.ORIENTATION_PORTRAIT

                    // Android resuelve automáticamente el calificador correcto:
                    // res/values, res/values-land, res/values-en o res/values-en-land
                    val localizedContext = createConfigurationContext(config)
                    val text = localizedContext.getString(R.string.tv_message)
                    val bg = ContextCompat.getColor(localizedContext, R.color.colorBackground)
                    val tc = ContextCompat.getColor(localizedContext, R.color.colorText)

                    val data = mapOf(
                        "text" to text,
                        "backgroundColor" to bg,
                        "textColor" to tc
                    )
                    result.success(data)
                }
                else -> result.notImplemented()
            }
        }
    }
}
