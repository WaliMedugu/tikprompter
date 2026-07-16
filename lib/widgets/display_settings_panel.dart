import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Slide-up panel for customizing teleprompter display settings.
/// Used on the camera screen via a DraggableScrollableSheet.
class DisplaySettingsPanel extends StatefulWidget {
  final double textSize;
  final Color textColor;
  final double bgOpacity;
  final bool mirrorH;
  final bool mirrorV;
  final String orientation; // 'portrait' | 'landscape'
  final ValueChanged<double> onTextSizeChanged;
  final ValueChanged<Color> onTextColorChanged;
  final ValueChanged<double> onBgOpacityChanged;
  final ValueChanged<bool> onMirrorHChanged;
  final ValueChanged<bool> onMirrorVChanged;
  final ValueChanged<String> onOrientationChanged;

  const DisplaySettingsPanel({
    super.key,
    required this.textSize,
    required this.textColor,
    required this.bgOpacity,
    required this.mirrorH,
    required this.mirrorV,
    required this.orientation,
    required this.onTextSizeChanged,
    required this.onTextColorChanged,
    required this.onBgOpacityChanged,
    required this.onMirrorHChanged,
    required this.onMirrorVChanged,
    required this.onOrientationChanged,
  });

  @override
  State<DisplaySettingsPanel> createState() => _DisplaySettingsPanelState();
}

class _DisplaySettingsPanelState extends State<DisplaySettingsPanel> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textMuted.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                const Text(
                  'Display Settings',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 24),
          // Text Size
          _SettingsSection(
            label: 'Text Size',
            child: Row(
              children: [
                const Icon(Icons.text_fields_rounded,
                    size: 16, color: AppColors.textMuted),
                Expanded(
                  child: Slider(
                    value: widget.textSize.clamp(16, 72),
                    min: 16,
                    max: 72,
                    divisions: 28,
                    label: '${widget.textSize.round()}pt',
                    onChanged: widget.onTextSizeChanged,
                  ),
                ),
                Container(
                  width: 36,
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${widget.textSize.round()}',
                    style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, indent: 20, endIndent: 20),
          // Background Opacity
          _SettingsSection(
            label: 'Background Opacity',
            child: Row(
              children: [
                const Icon(Icons.opacity_rounded,
                    size: 16, color: AppColors.textMuted),
                Expanded(
                  child: Slider(
                    value: widget.bgOpacity,
                    min: 0.0,
                    max: 1.0,
                    divisions: 20,
                    label: '${(widget.bgOpacity * 100).round()}%',
                    onChanged: widget.onBgOpacityChanged,
                  ),
                ),
                Container(
                  width: 42,
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${(widget.bgOpacity * 100).round()}%',
                    style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, indent: 20, endIndent: 20),
          // Text Color
          _SettingsSection(
            label: 'Text Color',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: AppColors.teleprompterTextColors.map((c) {
                  final isSelected = widget.textColor.toARGB32() == c.toARGB32();
                  return GestureDetector(
                    onTap: () => widget.onTextColorChanged(c),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: c.withValues(alpha: 0.5),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                )
                              ]
                            : null,
                      ),
                      child: isSelected
                          ? Icon(Icons.check_rounded,
                              size: 16,
                              color: c == Colors.white
                                  ? Colors.black
                                  : Colors.white)
                          : null,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const Divider(height: 1, indent: 20, endIndent: 20),
          // Mirroring toggles
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: _MirrorToggle(
                    label: 'Mirror H',
                    icon: Icons.flip_rounded,
                    value: widget.mirrorH,
                    onChanged: widget.onMirrorHChanged,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MirrorToggle(
                    label: 'Mirror V',
                    icon: Icons.flip_camera_android_rounded,
                    value: widget.mirrorV,
                    onChanged: widget.onMirrorVChanged,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, indent: 20, endIndent: 20),
          // Orientation Toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Orientation',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onOrientationChanged('portrait'),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: widget.orientation == 'portrait'
                                ? AppColors.primary.withValues(alpha: 0.15)
                                : AppColors.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: widget.orientation == 'portrait'
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.phone_android_rounded,
                                  size: 18,
                                  color: widget.orientation == 'portrait'
                                      ? AppColors.primary
                                      : AppColors.textMuted),
                              const SizedBox(width: 8),
                              Text(
                                'Portrait',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: widget.orientation == 'portrait'
                                      ? AppColors.primary
                                      : AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onOrientationChanged('landscape'),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: widget.orientation == 'landscape'
                                ? AppColors.primary.withValues(alpha: 0.15)
                                : AppColors.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: widget.orientation == 'landscape'
                                  ? AppColors.primary
                                  : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.crop_landscape_rounded,
                                  size: 18,
                                  color: widget.orientation == 'landscape'
                                      ? AppColors.primary
                                      : AppColors.textMuted),
                              const SizedBox(width: 8),
                              Text(
                                'Landscape',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: widget.orientation == 'landscape'
                                      ? AppColors.primary
                                      : AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String label;
  final Widget child;

  const _SettingsSection({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
  }
}

class _MirrorToggle extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _MirrorToggle({
    required this.label,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: value
              ? AppColors.primary.withValues(alpha: 0.15)
              : AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value ? AppColors.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 18,
                color: value ? AppColors.primary : AppColors.textMuted),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: value ? AppColors.primary : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
