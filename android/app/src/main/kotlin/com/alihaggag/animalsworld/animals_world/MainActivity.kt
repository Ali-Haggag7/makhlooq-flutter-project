package com.alihaggag.animalsworld.animals_world

import android.media.AudioAttributes
import android.media.MediaPlayer
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var mediaPlayer: MediaPlayer? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "wildpedia/audio")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "playUrl" -> {
                        val url = call.argument<String>("url")
                        if (url.isNullOrBlank()) {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                        try {
                            stopPlayer()
                            val mp = MediaPlayer().apply {
                                setAudioAttributes(
                                    AudioAttributes.Builder()
                                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                                        .setUsage(AudioAttributes.USAGE_MEDIA)
                                        .build()
                                )
                                setDataSource(url)
                                setOnPreparedListener { it.start() }
                                setOnCompletionListener { stopPlayer() }
                                setOnErrorListener { _, _, _ ->
                                    stopPlayer()
                                    true
                                }
                                prepareAsync()
                            }
                            mediaPlayer = mp
                            result.success(true)
                        } catch (_: Exception) {
                            stopPlayer()
                            result.success(false)
                        }
                    }
                    "stop" -> {
                        stopPlayer()
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun stopPlayer() {
        try {
            mediaPlayer?.apply {
                if (isPlaying) stop()
                reset()
                release()
            }
        } catch (_: Exception) {
        } finally {
            mediaPlayer = null
        }
    }

    override fun onDestroy() {
        stopPlayer()
        super.onDestroy()
    }
}
