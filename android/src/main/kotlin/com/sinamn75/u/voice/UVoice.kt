package com.sinamn75.u.voice

import android.content.Context
import android.media.AudioAttributes
import android.media.MediaDataSource
import android.media.MediaPlayer
import android.speech.tts.TextToSpeech
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

/** Native side of UVoice ("u/voice"): reads a text aloud with the engine of the phone, which starts at the first use, and plays short recordings. */
class UVoiceHandler(
    private val context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler {
    private val channel = MethodChannel(messenger, "u/voice")
    private var engine: TextToSpeech? = null
    private var ready = false
    private var player: MediaPlayer? = null

    init {
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(
        call: MethodCall,
        result: MethodChannel.Result,
    ) {
        when (call.method) {
            "speak" -> {
                stopPlayer()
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
            "play" -> {
                if (ready) engine?.stop()
                stopPlayer()
                play(call.argument<ByteArray>("bytes") ?: ByteArray(0), call.argument<Double>("rate") ?: 1.0, result)
            }
            "stop" -> {
                stopPlayer()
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

    private fun play(
        bytes: ByteArray,
        rate: Double,
        result: MethodChannel.Result,
    ) {
        val p = MediaPlayer()
        player = p
        var answered = false

        fun answer(isPlaying: Boolean) {
            if (answered) return
            answered = true
            result.success(isPlaying)
        }
        try {
            p.setAudioAttributes(AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build())
            p.setDataSource(BytesSource(bytes))
            p.setOnPreparedListener {
                // Another one may have started meanwhile.
                if (player !== p) return@setOnPreparedListener answer(false)
                if (rate != 1.0) p.playbackParams = p.playbackParams.setSpeed(rate.toFloat())
                p.start()
                answer(true)
            }
            p.setOnErrorListener { _, _, _ ->
                answer(false)
                true
            }
            p.setOnCompletionListener { if (player === p) stopPlayer() }
            p.prepareAsync()
        } catch (_: Exception) {
            stopPlayer()
            answer(false)
        }
    }

    private fun stopPlayer() {
        player?.release()
        player = null
    }

    fun dispose() {
        stopPlayer()
        channel.setMethodCallHandler(null)
        engine?.shutdown()
        engine = null
        ready = false
    }
}

/** A recording in the memory, for the player. */
private class BytesSource(
    private val bytes: ByteArray,
) : MediaDataSource() {
    override fun readAt(
        position: Long,
        buffer: ByteArray,
        offset: Int,
        size: Int,
    ): Int {
        if (position >= bytes.size) return -1
        val count = minOf(size, bytes.size - position.toInt())
        System.arraycopy(bytes, position.toInt(), buffer, offset, count)
        return count
    }

    override fun getSize(): Long = bytes.size.toLong()

    override fun close() = Unit
}
