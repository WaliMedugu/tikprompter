import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Compact play/pause + speed controls bar for both the camera screen and overlay.
class ScrollControls extends StatelessWidget {
  final bool isPlaying;
  final double scrollSpeed; // px/s  range: 20–400
  final bool autoScrollEnabled;
  final bool autoScrollAvailable;
  final VoidCallback onPlayPause;
  final ValueChanged<double> onSpeedChanged;
  final VoidCallback? onScrollModeToggle;

  const ScrollControls({
    super.key,
    required this.isPlaying,
    required this.scrollSpeed,
    required this.autoScrollEnabled,
    required this.autoScrollAvailable,
    required this.onPlayPause,
    required this.onSpeedChanged,
    this.onScrollModeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: AppColors.surfaceElevated, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row 1: Slower | Play/Pause | Faster
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Slower
              _SpeedButton(
                icon: Icons.remove,
                onPressed: () => onSpeedChanged(
                    (scrollSpeed - 20).clamp(20, 400)),
              ),
              const SizedBox(width: 16),
              // Play/Pause
              GestureDetector(
                onTap: onPlayPause,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isPlaying
                        ? const LinearGradient(
                            colors: [Color(0xFFFF8E53), AppColors.primary],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isPlaying ? null : AppColors.surfaceElevated,
                    boxShadow: isPlaying
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.4),
                              blurRadius: 12,
                              spreadRadius: 2,
                            )
                          ]
                        : null,
                  ),
                  child: Icon(
                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Faster
              _SpeedButton(
                icon: Icons.add,
                onPressed: () => onSpeedChanged(
                    (scrollSpeed + 20).clamp(20, 400)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Row 2: Speed slider
          Row(
            children: [
              Icon(Icons.slow_motion_video_rounded,
                  size: 16, color: AppColors.textMuted),
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 7),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 14),
                  ),
                  child: Slider(
                    value: scrollSpeed.clamp(20, 400),
                    min: 20,
                    max: 400,
                    onChanged: onSpeedChanged,
                  ),
                ),
              ),
              Icon(Icons.fast_forward_rounded,
                  size: 16, color: AppColors.textMuted),
            ],
          ),
          // Row 3: Speed value + mode toggle
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${scrollSpeed.round()} px/s',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (onScrollModeToggle != null)
                GestureDetector(
                  onTap: autoScrollAvailable ? onScrollModeToggle : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: autoScrollEnabled && autoScrollAvailable
                          ? AppColors.accent.withValues(alpha: 0.2)
                          : AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: autoScrollEnabled && autoScrollAvailable
                            ? AppColors.accent
                            : AppColors.textMuted.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.mic_rounded,
                          size: 12,
                          color: autoScrollEnabled && autoScrollAvailable
                              ? AppColors.accent
                              : AppColors.textMuted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          autoScrollEnabled && autoScrollAvailable
                              ? 'Auto'
                              : autoScrollAvailable ? 'Auto' : 'Manual only',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: autoScrollEnabled && autoScrollAvailable
                                ? AppColors.accent
                                : AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SpeedButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _SpeedButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 20),
      ),
    );
  }
}
