import 'dart:async';
import 'package:flutter/services.dart';

/// Polls raw microphone amplitude via a native platform channel.
/// Returns amplitude values in the range [0.0, 1.0].
/// 0.0 = silence, 1.0 = loud speech.
class AudioAmplitudeService {
  static final AudioAmplitudeService instance =
      AudioAmplitudeService._internal();
  AudioAmplitudeService._internal();

  static const _channel =
      MethodChannel('com.blueparticle.tik_prompter/audio');

  StreamController<double>? _controller;
  Timer? _pollTimer;
  bool _isRunning = false;

  Stream<double>? get amplitudeStream => _controller?.stream;
  bool get isRunning => _isRunning;

  /// Start polling at [intervalMs] milliseconds.
  Future<bool> start({int intervalMs = 80}) async {
    if (_isRunning) return true;
    try {
      await _channel.invokeMethod('startAudioCapture');
      _isRunning = true;
      _controller = StreamController<double>.broadcast();
      _pollTimer = Timer.periodic(
        Duration(milliseconds: intervalMs),
        (_) => _poll(),
      );
      return true;
    } on PlatformException {
      return false;
    }
  }

  Future<void> stop() async {
    _pollTimer?.cancel();
    _pollTimer = null;
    _isRunning = false;
    if (_controller?.hasListener ?? false) {
      _controller?.add(0.0);
    }
    await _controller?.close();
    _controller = null;
    try {
      await _channel.invokeMethod('stopAudioCapture');
    } on PlatformException {
      // ignore cleanup errors
    }
  }

  Future<void> _poll() async {
    if (!_isRunning || _controller == null) return;
    try {
      final raw = await _channel.invokeMethod<double>('getAmplitude') ?? 0.0;
      _controller?.add(raw.clamp(0.0, 1.0));
    } on PlatformException {
      _controller?.add(0.0);
    }
  }
}
