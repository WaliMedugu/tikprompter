import 'dart:async';
import 'package:flutter/material.dart';
import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:camerawesome/pigeon.dart' show VideoOptions, VideoRecordingQuality;
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../../models/script.dart';
import '../../models/app_settings.dart';
import '../../services/settings_service.dart';
import '../../services/audio_amplitude_service.dart';
import '../../theme/app_colors.dart';
import '../../widgets/teleprompter_display.dart';
import '../../widgets/scroll_controls.dart';
import '../../widgets/display_settings_panel.dart';

class CameraScreen extends StatefulWidget {
  final Script? script;
  const CameraScreen({super.key, this.script});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver {
  late AppSettings _settings;
  late double _textSize;
  late Color _textColor;
  late double _bgOpacity;
  late bool _mirrorH;
  late bool _mirrorV;
  late String _orientation;
  late double _scrollSpeed;
  late bool _autoScrollEnabled;

  Script? _script;
  bool _isScrolling = false;
  bool _isRecording = false;
  bool _showControls = true;

  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _liveSpeedNotifier = ValueNotifier(80.0);

  // ── Auto-scroll ────────────────────────────────────────────────────────────
  StreamSubscription<double>? _amplitudeSub;
  final _silenceThreshold = 0.08;
  bool _inSilence = false;
  DateTime? _silenceStart;
  static const _silencePauseMs = 600;

  // ── SensorConfig ────────────────────────────────────────────────────────────
  late final SensorConfig _sensorConfig;
  bool _isFrontCamera = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _script = widget.script;
    final s = SettingsService.instance.settings;
    _settings = s;
    _textSize = s.textSize;
    _textColor = s.textColor;
    _bgOpacity = s.bgOpacity;
    _mirrorH = s.mirrorH;
    _mirrorV = s.mirrorV;
    _orientation = s.orientation;
    _scrollSpeed = s.scrollSpeed;
    _autoScrollEnabled = s.scrollMode == 'auto';
    _liveSpeedNotifier.value = _scrollSpeed;

    _sensorConfig = SensorConfig.single(
      sensor: Sensor.position(SensorPosition.front),
      aspectRatio: CameraAspectRatios.ratio_16_9,
      flashMode: FlashMode.none,
      zoom: 0.0,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _amplitudeSub?.cancel();
    AudioAmplitudeService.instance.stop();
    _scrollController.dispose();
    _liveSpeedNotifier.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _stopAutoScroll();
    }
  }

  // ── Permissions ────────────────────────────────────────────────────────────

  Future<bool> _checkPermissions() async {
    final camera = await Permission.camera.request();
    final mic = await Permission.microphone.request();
    return camera.isGranted && mic.isGranted;
  }

  // ── Auto-scroll ────────────────────────────────────────────────────────────

  Future<void> _startAutoScroll() async {
    final ok = await AudioAmplitudeService.instance.start();
    if (!ok) {
      setState(() => _autoScrollEnabled = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text(
                  'Microphone unavailable — switching to manual scroll.')),
        );
      }
      return;
    }
    _amplitudeSub =
        AudioAmplitudeService.instance.amplitudeStream?.listen(_onAmplitude);
  }

  void _stopAutoScroll() {
    _amplitudeSub?.cancel();
    _amplitudeSub = null;
    AudioAmplitudeService.instance.stop();
    _inSilence = false;
    _silenceStart = null;
  }

  void _onAmplitude(double amp) {
    if (!_isScrolling || !_autoScrollEnabled) return;
    if (amp < _silenceThreshold) {
      if (!_inSilence) {
        _inSilence = true;
        _silenceStart = DateTime.now();
      } else {
        final elapsed =
            DateTime.now().difference(_silenceStart!).inMilliseconds;
        if (elapsed >= _silencePauseMs) {
          _liveSpeedNotifier.value = (_scrollSpeed * 0.3).clamp(5.0, _scrollSpeed);
        }
      }
    } else {
      _inSilence = false;
      _silenceStart = null;
      _liveSpeedNotifier.value = _scrollSpeed;
    }
  }

  // ── Controls ───────────────────────────────────────────────────────────────

  void _toggleScroll() {
    setState(() => _isScrolling = !_isScrolling);
    if (_isScrolling && _autoScrollEnabled) {
      _startAutoScroll();
    } else if (!_isScrolling) {
      _stopAutoScroll();
    }
    _liveSpeedNotifier.value = _scrollSpeed;
  }

  void _onSpeedChanged(double v) {
    setState(() => _scrollSpeed = v);
    _liveSpeedNotifier.value = v;
    SettingsService.instance.update((s) => s.copyWith(scrollSpeed: v));
  }

  void _onScrollModeToggle() {
    setState(() => _autoScrollEnabled = !_autoScrollEnabled);
    SettingsService.instance.update(
        (s) => s.copyWith(scrollMode: _autoScrollEnabled ? 'auto' : 'manual'));
    if (_isScrolling) {
      if (_autoScrollEnabled) {
        _startAutoScroll();
      } else {
        _stopAutoScroll();
        _liveSpeedNotifier.value = _scrollSpeed;
      }
    }
  }

  void _saveDisplaySettings() {
    SettingsService.instance.update((s) => s.copyWith(
          textSize: _textSize,
          textColor: _textColor,
          bgOpacity: _bgOpacity,
          mirrorH: _mirrorH,
          mirrorV: _mirrorV,
          orientation: _orientation,
        ));
  }

  void _showDisplaySettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => DisplaySettingsPanel(
        textSize: _textSize,
        textColor: _textColor,
        bgOpacity: _bgOpacity,
        mirrorH: _mirrorH,
        mirrorV: _mirrorV,
        orientation: _orientation,
        onTextSizeChanged: (v) => setState(() => _textSize = v),
        onTextColorChanged: (v) => setState(() => _textColor = v),
        onBgOpacityChanged: (v) => setState(() => _bgOpacity = v),
        onMirrorHChanged: (v) => setState(() => _mirrorH = v),
        onMirrorVChanged: (v) => setState(() => _mirrorV = v),
        onOrientationChanged: (v) => setState(() => _orientation = v),
      ),
    ).then((_) => _saveDisplaySettings());
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder<bool>(
        future: _checkPermissions(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primary));
          }
          if (snap.data == false) {
            return _buildPermissionDenied();
          }
          return _buildCamera();
        },
      ),
    );
  }

  Widget _buildPermissionDenied() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.no_photography_rounded,
              size: 64, color: AppColors.textMuted),
          const SizedBox(height: 16),
          const Text('Camera & Microphone permissions required.',
              style: TextStyle(color: AppColors.textSecondary),
              textAlign: TextAlign.center),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: openAppSettings,
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Widget _buildCamera() {
    return CameraAwesomeBuilder.custom(
      sensorConfig: _sensorConfig,
      saveConfig: SaveConfig.video(
        pathBuilder: (sensors) async {
          final dir = await getTemporaryDirectory();
          final path = p.join(
              dir.path,
              'tikprompter_${DateTime.now().millisecondsSinceEpoch}.mp4');
          return SingleCaptureRequest(path, sensors.first);
        },
        videoOptions: VideoOptions(
          enableAudio: true,
          quality: VideoRecordingQuality.fhd,
        ),
      ),
      builder: (state, _) {
        return _buildOverlay(state);
      },
    );
  }

  Widget _buildOverlay(CameraState state) {
    return GestureDetector(
      onTap: () => setState(() => _showControls = !_showControls),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── Teleprompter overlay ─────────────────────────────────────────
          if (_script != null)
            Positioned(
              left: 16,
              right: 16,
              top: MediaQuery.of(context).padding.top + 80,
              bottom: 200,
              child: ValueListenableBuilder<double>(
                valueListenable: _liveSpeedNotifier,
                builder: (_, liveSpeed, __) => TeleprompterDisplay(
                  text: _script!.body,
                  textSize: _textSize,
                  textColor: _textColor,
                  bgOpacity: _bgOpacity,
                  mirrorH: _mirrorH,
                  mirrorV: _mirrorV,
                  orientation: _orientation,
                  isPlaying: _isScrolling,
                  scrollSpeed: liveSpeed,
                  scrollController: _scrollController,
                ),
              ),
            ),

          // ── No script placeholder ────────────────────────────────────────
          if (_script == null)
            Positioned(
              left: 16,
              right: 16,
              top: MediaQuery.of(context).padding.top + 80,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.5)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_circle_outline_rounded,
                        color: AppColors.primary, size: 20),
                    SizedBox(width: 8),
                    Text('Go to Library to pick a script',
                        style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),

          // ── Top controls ─────────────────────────────────────────────────
          AnimatedOpacity(
            opacity: _showControls ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Camera flip
                      _ControlButton(
                        icon: Icons.flip_camera_ios_rounded,
                        onTap: () {
                          setState(() => _isFrontCamera = !_isFrontCamera);
                          state.switchCameraSensor();
                        },
                      ),
                      // Recording indicator
                      if (_isRecording)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.recording.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle),
                              ),
                              const SizedBox(width: 6),
                              const Text('REC',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        )
                      else
                        const SizedBox.shrink(),
                      // FPS toggle
                      _ControlButton(
                        label: '${_settings.selectedFps}fps',
                        onTap: () async {
                          final newFps = _settings.selectedFps == 30 ? 60 : 30;
                          await SettingsService.instance
                              .update((s) => s.copyWith(selectedFps: newFps));
                          setState(() =>
                              _settings = SettingsService.instance.settings);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Bottom controls ───────────────────────────────────────────────
          AnimatedOpacity(
            opacity: _showControls ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: ScrollControls(
                        isPlaying: _isScrolling,
                        scrollSpeed: _scrollSpeed,
                        autoScrollEnabled: _autoScrollEnabled,
                        autoScrollAvailable: true,
                        onPlayPause: _toggleScroll,
                        onSpeedChanged: _onSpeedChanged,
                        onScrollModeToggle: _onScrollModeToggle,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _ControlButton(
                            icon: Icons.tune_rounded,
                            onTap: _showDisplaySettings,
                          ),
                          // Record button
                          state.when(
                            onVideoMode: (s) => _RecordButton(
                              isRecording: false,
                              onTap: () async {
                                await s.startRecording();
                                setState(() => _isRecording = true);
                              },
                            ),
                            onVideoRecordingMode: (s) => _RecordButton(
                              isRecording: true,
                              onTap: () async {
                                await s.stopRecording();
                                setState(() {
                                  _isRecording = false;
                                  _isScrolling = false;
                                });
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text('Video saved to gallery')),
                                  );
                                }
                              },
                            ),
                            onPhotoMode: (_) => const SizedBox(
                                width: 72, height: 72),
                            onPreparingCamera: (_) => const SizedBox(
                                width: 72, height: 72),
                          ),
                          _ControlButton(
                            icon: Icons.description_rounded,
                            onTap: () {
                              // Inform user to go to Library tab
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Pick a script from the Library tab.')),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData? icon;
  final String? label;
  final VoidCallback onTap;

  const _ControlButton({this.icon, this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: Colors.white.withValues(alpha: 0.15), width: 1),
        ),
        child: icon != null
            ? Icon(icon, color: Colors.white, size: 22)
            : Text(label ?? '',
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13)),
      ),
    );
  }
}

class _RecordButton extends StatelessWidget {
  final bool isRecording;
  final VoidCallback onTap;

  const _RecordButton({required this.isRecording, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: isRecording ? 28 : 56,
            height: isRecording ? 28 : 56,
            decoration: BoxDecoration(
              color: AppColors.recording,
              borderRadius: BorderRadius.circular(isRecording ? 6 : 28),
            ),
          ),
        ],
      ),
    );
  }
}
