import 'dart:async';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import '../../models/script.dart';
import '../../models/folder.dart';
import '../../services/database_service.dart';
import '../../theme/app_colors.dart';

class ScriptEditorScreen extends StatefulWidget {
  final Script? script;
  final int? defaultFolderId;
  final bool importMode;

  const ScriptEditorScreen({
    super.key,
    this.script,
    this.defaultFolderId,
    this.importMode = false,
  });

  @override
  State<ScriptEditorScreen> createState() => _ScriptEditorScreenState();
}

class _ScriptEditorScreenState extends State<ScriptEditorScreen> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  Timer? _autoSaveTimer;
  bool _isDirty = false;
  bool _isSaving = false;
  Script? _savedScript;
  int? _folderId;
  List<Folder> _folders = [];

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.script?.title ?? '');
    _bodyController =
        TextEditingController(text: widget.script?.body ?? '');
    _folderId = widget.script?.folderId ?? widget.defaultFolderId;
    _savedScript = widget.script;

    _titleController.addListener(_markDirty);
    _bodyController.addListener(_markDirty);

    _loadFolders();

    // Auto-save every 30 seconds
    _autoSaveTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_isDirty) _autoSave();
    });

    if (widget.importMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _importFile());
    }
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _loadFolders() async {
    final folders = await DatabaseService.instance.getAllFolders();
    if (mounted) setState(() => _folders = folders);
  }

  void _markDirty() {
    if (!_isDirty) setState(() => _isDirty = true);
  }

  Future<void> _autoSave() async {
    if (!_isDirty) return;
    setState(() => _isSaving = true);
    await _save(showFeedback: false);
    if (mounted) setState(() => _isSaving = false);
  }

  Future<void> _save({bool showFeedback = true}) async {
    final title = _titleController.text.trim();
    final body = _bodyController.text;

    if (title.isEmpty) {
      if (showFeedback) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add a title.')),
        );
      }
      return;
    }

    final db = DatabaseService.instance;
    final now = DateTime.now();

    if (_savedScript?.id != null) {
      final updated = _savedScript!.copyWith(
        title: title,
        body: body,
        folderId: _folderId,
        clearFolder: _folderId == null,
        updatedAt: now,
      );
      await db.updateScript(updated);
      _savedScript = updated;
    } else {
      final newScript = Script(
        title: title,
        body: body,
        folderId: _folderId,
        createdAt: now,
        updatedAt: now,
      );
      final id = await db.insertScript(newScript);
      _savedScript = newScript.copyWith(id: id);
    }

    if (mounted) {
      setState(() {
        _isDirty = false;
      });
      if (showFeedback) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Script saved'),
              duration: Duration(seconds: 1)),
        );
      }
    }
  }

  Future<void> _importFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['txt'],
    );
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final content = await file.readAsString();
      final name = result.files.single.name.replaceAll('.txt', '');
      setState(() {
        _titleController.text = name;
        _bodyController.text = content;
        _isDirty = true;
      });
    }
  }

  Future<void> _delete() async {
    if (_savedScript?.id == null) {
      Navigator.pop(context);
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Delete Script',
            style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('This action cannot be undone.',
            style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel',
                  style: TextStyle(color: AppColors.textMuted))),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete',
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700))),
        ],
      ),
    );
    if (confirmed == true) {
      await DatabaseService.instance.deleteScript(_savedScript!.id!);
      if (mounted) Navigator.pop(context);
    }
  }

  Future<void> _showFolderPicker() async {
    final selected = await showModalBottomSheet<int?>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.textMuted.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text('Move to Folder',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
            ),
            ListTile(
              leading: const Icon(Icons.clear_rounded,
                  color: AppColors.textMuted),
              title: const Text('No folder (unfiled)',
                  style: TextStyle(color: AppColors.textPrimary)),
              onTap: () => Navigator.pop(ctx, -1),
            ),
            ..._folders.map((f) => ListTile(
                  leading:
                      const Icon(Icons.folder_rounded, color: AppColors.accent),
                  title: Text(f.name,
                      style: const TextStyle(color: AppColors.textPrimary)),
                  trailing: _folderId == f.id
                      ? const Icon(Icons.check_rounded,
                          color: AppColors.primary)
                      : null,
                  onTap: () => Navigator.pop(ctx, f.id),
                )),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );

    if (selected != null) {
      setState(() {
        _folderId = selected == -1 ? null : selected;
        _isDirty = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNew = _savedScript?.id == null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(isNew ? 'New Script' : 'Edit Script'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () async {
            final nav = Navigator.of(context);
            if (_isDirty) await _save(showFeedback: false);
            nav.pop();
          },
        ),
        actions: [
          // Folder indicator/picker
          if (_folders.isNotEmpty)
            IconButton(
              tooltip: 'Move to folder',
              icon: Icon(
                _folderId != null
                    ? Icons.folder_rounded
                    : Icons.folder_open_rounded,
                color: _folderId != null
                    ? AppColors.accent
                    : AppColors.textMuted,
              ),
              onPressed: _showFolderPicker,
            ),
          // Delete (only for existing scripts)
          if (!isNew)
            IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline_rounded,
                  color: AppColors.primary),
              onPressed: _delete,
            ),
          // Save
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton(
              onPressed: () => _save(showFeedback: true),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: _isSaving
                    ? const SizedBox(
                        key: ValueKey('loading'),
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: AppColors.primary))
                    : Text(
                        key: const ValueKey('save'),
                        'Save',
                        style: TextStyle(
                          color: _isDirty
                              ? AppColors.primary
                              : AppColors.textMuted,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Auto-save indicator
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _isSaving ? 28 : 0,
            color: AppColors.accent.withValues(alpha: 0.1),
            child: const Center(
              child: Text(
                'Auto-saving…',
                style:
                    TextStyle(fontSize: 12, color: AppColors.accent),
              ),
            ),
          ),
          // Title
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              controller: _titleController,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Script title...',
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 1,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(
                color: AppColors.surfaceElevated, height: 1, thickness: 1),
          ),
          // Body
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                controller: _bodyController,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  height: 1.7,
                ),
                decoration: const InputDecoration(
                  hintText: 'Start typing your script here...',
                  border: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                ),
                textCapitalization: TextCapitalization.sentences,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ),
          // Word/char count
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ValueListenableBuilder(
                    valueListenable: _bodyController,
                    builder: (_, v, __) {
                      final words = v.text.trim().isEmpty
                          ? 0
                          : v.text.trim().split(RegExp(r'\s+')).length;
                      return Text(
                        '$words word${words == 1 ? '' : 's'} · ${v.text.length} chars',
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textMuted),
                      );
                    },
                  ),
                  if (_folderId != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.folder_rounded,
                            size: 12, color: AppColors.accent),
                        const SizedBox(width: 4),
                        Text(
                          _folders
                              .firstWhere((f) => f.id == _folderId,
                                  orElse: () => Folder(
                                      name: '', createdAt: DateTime.now()))
                              .name,
                          style: const TextStyle(
                              fontSize: 11, color: AppColors.accent),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
