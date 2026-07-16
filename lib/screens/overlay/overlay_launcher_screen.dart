import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/script.dart';
import '../../services/database_service.dart';
import '../../theme/app_colors.dart';

class OverlayLauncherScreen extends StatefulWidget {
  const OverlayLauncherScreen({super.key});

  @override
  State<OverlayLauncherScreen> createState() =>
      _OverlayLauncherScreenState();
}

class _OverlayLauncherScreenState extends State<OverlayLauncherScreen>
    with WidgetsBindingObserver {
  static const _channel =
      MethodChannel('com.blueparticle.tik_prompter/overlay');

  List<Script> _scripts = [];
  Script? _selectedScript;
  bool _overlayActive = false;
  bool _hasPermission = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermission();
    }
  }

  Future<void> _load() async {
    await _checkPermission();
    final scripts = await DatabaseService.instance.getAllScripts();
    if (mounted) {
      setState(() {
        _scripts = scripts;
        _loading = false;
      });
    }
  }

  Future<void> _checkPermission() async {
    bool granted = false;
    try {
      final result =
          await _channel.invokeMethod<bool>('hasOverlayPermission') ?? false;
      granted = result;
    } on PlatformException {
      granted = false;
    }
    if (mounted) setState(() => _hasPermission = granted);
  }

  Future<void> _requestPermission() async {
    try {
      await _channel.invokeMethod('requestOverlayPermission');
    } on PlatformException {
      // Permission request opened system settings
    }
  }

  Future<void> _launchOverlay() async {
    if (_selectedScript == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a script first.')),
      );
      return;
    }
    if (!_hasPermission) {
      _showPermissionSheet();
      return;
    }
    try {
      await _channel.invokeMethod('startOverlay', {
        'scriptText': _selectedScript!.body,
        'textSize': 28.0,
        'scrollSpeed': 80.0,
      });
      setState(() => _overlayActive = true);
    } on PlatformException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not start overlay: ${e.message}')),
      );
    }
  }

  Future<void> _stopOverlay() async {
    try {
      await _channel.invokeMethod('stopOverlay');
    } on PlatformException {
      // ignore
    }
    setState(() => _overlayActive = false);
  }

  void _showPermissionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.security_rounded,
                  color: AppColors.primary, size: 28),
            ),
            const SizedBox(height: 16),
            const Text(
              'Overlay Permission Required',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'TikPrompter needs the "Draw Over Other Apps" permission to display your script over TikTok and other apps.\n\nThis does not allow TikPrompter to see or interact with other apps — it only enables the floating window.',
              style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.6),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _requestPermission();
                },
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Open System Settings',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Overlay Mode')),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary))
          : CustomScrollView(
              slivers: [
                // Permission banner
                if (!_hasPermission)
                  SliverToBoxAdapter(child: _PermissionBanner(onTap: _showPermissionSheet)),

                // Overlay active banner
                if (_overlayActive)
                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: AppColors.success.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                                color: AppColors.success,
                                shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text('Overlay is active',
                                style: TextStyle(
                                    color: AppColors.success,
                                    fontWeight: FontWeight.w600)),
                          ),
                          TextButton(
                            onPressed: _stopOverlay,
                            child: const Text('Stop',
                                style: TextStyle(color: AppColors.primary)),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Description card
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1E1F35), Color(0xFF252840)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.picture_in_picture_alt_rounded,
                              size: 40, color: AppColors.primary),
                          const SizedBox(height: 12),
                          const Text(
                            'Float your script over any app — including TikTok.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _FeatureChip(Icons.open_with_rounded, 'Drag'),
                              const SizedBox(width: 8),
                              _FeatureChip(Icons.aspect_ratio_rounded, 'Resize'),
                              const SizedBox(width: 8),
                              _FeatureChip(Icons.close_rounded, 'Closeable'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Script selector header
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'SELECT SCRIPT',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textMuted,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),

                // Scripts list
                if (_scripts.isEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(
                        child: Text(
                          'No scripts yet. Create one in the Library tab.',
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (_, i) => _ScriptSelectTile(
                        script: _scripts[i],
                        isSelected: _selectedScript?.id == _scripts[i].id,
                        onTap: () => setState(
                            () => _selectedScript = _scripts[i]),
                      ),
                      childCount: _scripts.length,
                    ),
                  ),

                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: _overlayActive
              ? OutlinedButton(
                  onPressed: _stopOverlay,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppColors.primary),
                  ),
                  child: const Text('Stop Overlay',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                )
              : ElevatedButton(
                  onPressed: _selectedScript != null ? _launchOverlay : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.primary,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.launch_rounded, size: 20),
                      SizedBox(width: 8),
                      Text('Launch Overlay',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.textMuted),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _PermissionBanner extends StatelessWidget {
  final VoidCallback onTap;
  const _PermissionBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.secondary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.secondary.withValues(alpha: 0.4)),
        ),
        child: const Row(
          children: [
            Icon(Icons.warning_amber_rounded,
                color: AppColors.secondary, size: 20),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Overlay permission not granted. Tap to grant.',
                style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14, color: AppColors.secondary),
          ],
        ),
      ),
    );
  }
}

class _ScriptSelectTile extends StatelessWidget {
  final Script script;
  final bool isSelected;
  final VoidCallback onTap;

  const _ScriptSelectTile({
    required this.script,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.12)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.description_rounded,
              size: 20,
              color: isSelected ? AppColors.primary : AppColors.textMuted,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                script.title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle_rounded,
                  color: AppColors.primary, size: 22),
          ],
        ),
      ),
    );
  }
}
