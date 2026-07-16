import 'package:flutter/material.dart';
import '../../models/app_settings.dart';
import '../../services/settings_service.dart';
import '../../theme/app_colors.dart';
import '../../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late AppSettings _settings;
  int? _expandedFaqIndex;

  final _languages = [
    ('en', 'English'),
    ('es', 'Español'),
    ('pt', 'Português'),
    ('hi', 'हिन्दी'),
    ('fr', 'Français'),
  ];

  final _faqs = [
    (
      'How does auto-scroll work?',
      'TikPrompter listens to the microphone amplitude. When you pause speaking for more than ~600ms, scrolling slows automatically. When you resume, it speeds back up. This requires microphone permission and only works in the in-app camera mode.'
    ),
    (
      'Will my script appear in the recorded video?',
      'No. The script overlay is displayed on your screen only — it is never burned into the video output. The camera records exactly what it sees through the lens.'
    ),
    (
      'How do I use the overlay with TikTok?',
      'Go to the Overlay tab, select your script, and tap Launch Overlay. Then open TikTok. The floating window will be visible — drag and resize it as needed. Record natively inside TikTok as usual.'
    ),
    (
      'Does TikPrompter need internet?',
      'Never. TikPrompter is fully offline. All scripts, settings, and recordings stay on your device.'
    ),
    (
      'What is the "Draw Over Other Apps" permission for?',
      'This Android permission lets TikPrompter display a floating window on top of other apps like TikTok. TikPrompter never reads, modifies, or interacts with other apps — it only places its own window above them.'
    ),
  ];

  @override
  void initState() {
    super.initState();
    _settings = SettingsService.instance.settings;
  }

  Future<void> _updateSettings(AppSettings s) async {
    await SettingsService.instance.save(s);
    if (mounted) setState(() => _settings = s);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          // ── Appearance ─────────────────────────────────────────────
          _SectionHeader('DEFAULT APPEARANCE'),
          _SettingsTile(
            icon: Icons.text_fields_rounded,
            iconColor: AppColors.accent,
            title: 'Text Size',
            subtitle: '${_settings.textSize.round()}pt',
            child: Slider(
              value: _settings.textSize.clamp(16, 72),
              min: 16,
              max: 72,
              divisions: 28,
              label: '${_settings.textSize.round()}pt',
              onChanged: (v) =>
                  _updateSettings(_settings.copyWith(textSize: v)),
            ),
          ),
          _SettingsTile(
            icon: Icons.opacity_rounded,
            iconColor: AppColors.secondary,
            title: 'Background Opacity',
            subtitle: '${(_settings.bgOpacity * 100).round()}%',
            child: Slider(
              value: _settings.bgOpacity,
              min: 0,
              max: 1,
              divisions: 20,
              onChanged: (v) =>
                  _updateSettings(_settings.copyWith(bgOpacity: v)),
            ),
          ),
          _SettingsTile(
            icon: Icons.speed_rounded,
            iconColor: AppColors.primary,
            title: 'Default Scroll Speed',
            subtitle: '${_settings.scrollSpeed.round()} px/s',
            child: Slider(
              value: _settings.scrollSpeed.clamp(20, 400),
              min: 20,
              max: 400,
              divisions: 38,
              onChanged: (v) =>
                  _updateSettings(_settings.copyWith(scrollSpeed: v)),
            ),
          ),
          // Text color
          _SettingsTile(
            icon: Icons.palette_rounded,
            iconColor: _settings.textColor,
            title: 'Default Text Color',
            subtitle: '',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Wrap(
                spacing: 10,
                runSpacing: 8,
                children: AppColors.teleprompterTextColors.map((c) {
                  final sel = _settings.textColor.toARGB32() == c.toARGB32();
                  return GestureDetector(
                    onTap: () =>
                        _updateSettings(_settings.copyWith(textColor: c)),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: sel ? AppColors.primary : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: sel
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
          // FPS default
          _SettingsTile(
            icon: Icons.videocam_rounded,
            iconColor: AppColors.accent,
            title: 'Default Frame Rate',
            subtitle: '${_settings.selectedFps} FPS',
            child: Row(
              children: [30, 60].map((fps) {
                final selected = _settings.selectedFps == fps;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('$fps fps'),
                    selected: selected,
                    onSelected: (_) =>
                        _updateSettings(_settings.copyWith(selectedFps: fps)),
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    labelStyle: TextStyle(
                      color: selected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: AppColors.surfaceElevated,
                    side: BorderSide(
                        color: selected ? AppColors.primary : Colors.transparent),
                  ),
                );
              }).toList(),
            ),
          ),

          // ── Language ───────────────────────────────────────────────
          _SectionHeader('LANGUAGE'),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: _languages.asMap().entries.map((e) {
                final i = e.key;
                final (code, name) = e.value;
                final isSelected = _settings.language == code;
                return Column(
                  children: [
                    ListTile(
                      title: Text(name,
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                          )),
                      trailing: isSelected
                          ? const Icon(Icons.check_rounded,
                              color: AppColors.primary)
                          : null,
                      onTap: () async {
                        await _updateSettings(
                            _settings.copyWith(language: code));
                        if (context.mounted) {
                          TikPrompterApp.setLocale(
                              context, Locale(code));
                        }
                      },
                    ),
                    if (i < _languages.length - 1)
                      const Divider(
                          height: 1, indent: 16, endIndent: 16),
                  ],
                );
              }).toList(),
            ),
          ),

          // ── Help & FAQ ─────────────────────────────────────────────
          _SectionHeader('HELP & FAQ'),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: _faqs.asMap().entries.map((e) {
                final i = e.key;
                final (q, a) = e.value;
                final expanded = _expandedFaqIndex == i;
                return Column(
                  children: [
                    ListTile(
                      title: Text(q,
                          style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14)),
                      trailing: Icon(
                        expanded
                            ? Icons.expand_less_rounded
                            : Icons.expand_more_rounded,
                        color: AppColors.textMuted,
                      ),
                      onTap: () => setState(() =>
                          _expandedFaqIndex = expanded ? null : i),
                    ),
                    if (expanded)
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: Text(a,
                            style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                                height: 1.6)),
                      ),
                    if (i < _faqs.length - 1)
                      const Divider(height: 1, indent: 16, endIndent: 16),
                  ],
                );
              }).toList(),
            ),
          ),

          // ── App info ───────────────────────────────────────────────
          _SectionHeader('ABOUT'),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const ListTile(
              leading: Icon(Icons.info_outline_rounded,
                  color: AppColors.textMuted),
              title: Text('Version',
                  style: TextStyle(color: AppColors.textPrimary)),
              trailing: Text('1.0.0',
                  style: TextStyle(
                      color: AppColors.textMuted, fontWeight: FontWeight.w500)),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.textMuted,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget child;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: iconColor),
              ),
              const SizedBox(width: 12),
              Text(title,
                  style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 14)),
              const Spacer(),
              if (subtitle.isNotEmpty)
                Text(subtitle,
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
