package com.sinamn75.u.voice

import android.content.Context
import android.speech.tts.TextToSpeech
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

/** Native side of UVoice ("u/voice"): reads a text aloud with the engine of the phone, which starts at the first use. */
class UVoiceHandler(
    private val context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler {
    private val channel = MethodChannel(messenger, "u/voice")
    private var engine: TextToSpeech? = null
    private var ready = false

    init {
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(
        call: MethodCall,
        result: MethodChannel.Result,
    ) {
        when (call.method) {
            "speak" -> {
                val text = call.argument<String>("text") ?: ""
                val language = call.argument<String>("language") ?: ""
                val rate = call.argument<Double>("rate") ?: 1.0
                if (ready) return result.success(speak(text, language, rate))
                engine?.shutdown()
                engine =
                    TextToSpeech(context) { status ->
                        ready = status == TextToSpeech.SUCCESS
                        result.success(ready && speak(text, language, rate))
                    }
            }
            "stop" -> {
                if (ready) engine?.stop()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun speak(
        text: String,
        language: String,
        rate: Double,
    ): Boolean {
        val e = engine ?: return false
        if (e.setLanguage(Locale.forLanguageTag(language)) < TextToSpeech.LANG_AVAILABLE) return false
        e.setSpeechRate(rate.toFloat())
        return e.speak(text, TextToSpeech.QUEUE_FLUSH, null, "u") == TextToSpeech.SUCCESS
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
        engine?.shutdown()
        engine = null
        ready = false
    }
}
