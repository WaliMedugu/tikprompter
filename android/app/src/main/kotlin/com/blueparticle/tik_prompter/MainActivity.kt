package com.blueparticle.tik_prompter

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlin.math.abs
import kotlin.math.sqrt

class MainActivity : FlutterActivity() {

    companion object {
        const val OVERLAY_CHANNEL = "com.blueparticle.tik_prompter/overlay"
        const val AUDIO_CHANNEL = "com.blueparticle.tik_prompter/audio"
    }

    // ── AudioRecord for amplitude detection ───────────────────────────────
    private var audioRecord: AudioRecord? = null
    private val sampleRate = 16000
    private val bufferSize = AudioRecord.getMinBufferSize(
        sampleRate,
        AudioFormat.CHANNEL_IN_MONO,
        AudioFormat.ENCODING_PCM_16BIT
    ).coerceAtLeast(3200)

    // ── Overlay service reference ──────────────────────────────────────────
    private var overlayServiceIntent: Intent? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // ── Overlay channel ────────────────────────────────────────────────
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, OVERLAY_CHANNEL)
            .setMethodCallHandler { call, result ->
                handleOverlayCall(call, result)
            }

        // ── Audio amplitude channel ────────────────────────────────────────
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, AUDIO_CHANNEL)
            .setMethodCallHandler { call, result ->
                handleAudioCall(call, result)
            }
    }

    // ── Overlay channel handler ────────────────────────────────────────────

    private fun handleOverlayCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "hasOverlayPermission" -> {
                result.success(Settings.canDrawOverlays(this))
            }
            "requestOverlayPermission" -> {
                val intent = Intent(
                    Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:$packageName")
                )
                startActivity(intent)
                result.success(null)
            }
            "startOverlay" -> {
                if (!Settings.canDrawOverlays(this)) {
                    result.error("NO_PERMISSION", "Overlay permission not granted", null)
                    return
                }
                val scriptText = call.argument<String>("scriptText") ?: ""
                val textSize = call.argument<Double>("textSize") ?: 28.0
                val scrollSpeed = call.argument<Double>("scrollSpeed") ?: 80.0

                val intent = Intent(this, OverlayService::class.java).apply {
                    putExtra("scriptText", scriptText)
                    putExtra("textSize", textSize.toFloat())
                    putExtra("scrollSpeed", scrollSpeed.toFloat())
                }
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    startForegroundService(intent)
                } else {
                    startService(intent)
                }
                overlayServiceIntent = intent
                result.success(true)
            }
            "stopOverlay" -> {
                val intent = Intent(this, OverlayService::class.java)
                stopService(intent)
                overlayServiceIntent = null
                result.success(true)
            }
            else -> result.notImplemented()
        }
    }

    // ── Audio amplitude handler ────────────────────────────────────────────

    private fun handleAudioCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "startAudioCapture" -> {
                if (ContextCompat.checkSelfPermission(
                        this, Manifest.permission.RECORD_AUDIO
                    ) != PackageManager.PERMISSION_GRANTED
                ) {
                    result.error("NO_MIC_PERMISSION", "Microphone permission denied", null)
                    return
                }
                if (audioRecord == null || audioRecord!!.state == AudioRecord.STATE_UNINITIALIZED) {
                    audioRecord = AudioRecord(
                        MediaRecorder.AudioSource.MIC,
                        sampleRate,
                        AudioFormat.CHANNEL_IN_MONO,
                        AudioFormat.ENCODING_PCM_16BIT,
                        bufferSize
                    )
                }
                if (audioRecord!!.state == AudioRecord.STATE_INITIALIZED) {
                    if (audioRecord!!.recordingState != AudioRecord.RECORDSTATE_RECORDING) {
                        audioRecord!!.startRecording()
                    }
                    result.success(true)
                } else {
                    result.error("AUDIO_INIT_FAIL", "AudioRecord failed to initialize", null)
                }
            }
            "stopAudioCapture" -> {
                audioRecord?.let {
                    if (it.recordingState == AudioRecord.RECORDSTATE_RECORDING) {
                        it.stop()
                    }
                    it.release()
                }
                audioRecord = null
                result.success(true)
            }
            "getAmplitude" -> {
                val ar = audioRecord
                if (ar == null || ar.recordingState != AudioRecord.RECORDSTATE_RECORDING) {
                    result.success(0.0)
                    return
                }
                val buffer = ShortArray(bufferSize / 2)
                val read = ar.read(buffer, 0, buffer.size)
                if (read <= 0) {
                    result.success(0.0)
                    return
                }
                // RMS amplitude normalised to [0, 1]
                var sumSq = 0.0
                for (i in 0 until read) {
                    sumSq += (buffer[i].toDouble() / Short.MAX_VALUE).let { it * it }
                }
                val rms = sqrt(sumSq / read)
                result.success(rms.coerceIn(0.0, 1.0))
            }
            else -> result.notImplemented()
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        audioRecord?.let {
            if (it.recordingState == AudioRecord.RECORDSTATE_RECORDING) it.stop()
            it.release()
        }
        audioRecord = null
    }
}
