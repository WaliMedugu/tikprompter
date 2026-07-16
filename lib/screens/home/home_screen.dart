import 'package:flutter/material.dart';
import '../../models/script.dart';
import '../../models/folder.dart';
import '../../services/database_service.dart';
import '../../theme/app_colors.dart';
import '../editor/script_editor_screen.dart';
import '../camera/camera_screen.dart';
import '../overlay/overlay_launcher_screen.dart';
import '../settings/settings_screen.dart';
import 'widgets/script_card.dart';
import 'widgets/folder_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedTab = 0;
  final _searchController = TextEditingController();
  String _searchQuery = '';
  int? _selectedFolderId; // null = all scripts / search mode
  String? _selectedFolderName;

  List<Script> _scripts = [];
  List<Folder> _folders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    final db = DatabaseService.instance;
    final scripts = _searchQuery.isNotEmpty
        ? await db.searchScripts(_searchQuery)
        : _selectedFolderId != null
            ? await db.getScriptsByFolder(_selectedFolderId!)
            : await db.getAllScripts();
    final folders = await db.getAllFolders();
    if (mounted) {
      setState(() {
        _scripts = scripts;
        _folders = folders;
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String q) {
    _searchQuery = q;
    _selectedFolderId = null;
    _selectedFolderName = null;
    _loadData();
  }

  void _selectFolder(Folder folder) {
    setState(() {
      _selectedFolderId = folder.id;
      _selectedFolderName = folder.name;
      _searchQuery = '';
      _searchController.clear();
    });
    _loadData();
  }

  void _clearFolder() {
    setState(() {
      _selectedFolderId = null;
      _selectedFolderName = null;
    });
    _loadData();
  }

  Future<void> _newScript() async {
    await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => ScriptEditorScreen(
                defaultFolderId: _selectedFolderId)));
    _loadData();
  }

  Future<void> _importTxt() async {
    await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => ScriptEditorScreen(
                defaultFolderId: _selectedFolderId, importMode: true)));
    _loadData();
  }

  Future<void> _newFolder() async {
    final name = await showFolderDialog(context);
    if (name != null && name.isNotEmpty) {
      await DatabaseService.instance.insertFolder(
          Folder(name: name, createdAt: DateTime.now()));
      _loadData();
    }
  }

  Future<void> _deleteScript(Script script) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Delete Script',
            style: TextStyle(color: AppColors.textPrimary)),
        content: Text('Delete "${script.title}"? This cannot be undone.',
            style: const TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel',
                style: TextStyle(color: AppColors.textMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await DatabaseService.instance.deleteScript(script.id!);
      _loadData();
    }
  }

  Future<void> _deleteFolder(Folder folder) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Delete Folder',
            style: TextStyle(color: AppColors.textPrimary)),
        content: Text(
            'Delete "${folder.name}"? Scripts inside will become unfiled.',
            style: const TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel',
                style: TextStyle(color: AppColors.textMuted)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await DatabaseService.instance.deleteFolder(folder.id!);
      if (_selectedFolderId == folder.id) _clearFolder();
      _loadData();
    }
  }

  Widget _buildLibraryTab() {
    return CustomScrollView(
      slivers: [
        // Search bar
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Search scripts...',
                prefixIcon: const Icon(Icons.search_rounded,
                    color: AppColors.textMuted),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded,
                            color: AppColors.textMuted),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
              ),
            ),
          ),
        ),

        // Folder chips (only show when not searching)
        if (_searchQuery.isEmpty)
          SliverToBoxAdapter(
            child: _FolderChipsRow(
              folders: _folders,
              selectedFolderId: _selectedFolderId,
              onFolderSelected: _selectFolder,
              onClearFolder: _clearFolder,
              onNewFolder: _newFolder,
              onDeleteFolder: _deleteFolder,
            ),
          ),

        // Breadcrumb when folder selected
        if (_selectedFolderName != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _clearFolder,
                    child: const Icon(Icons.arrow_back_ios_rounded,
                        size: 14, color: AppColors.textMuted),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _selectedFolderName!,
                    style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),

        // Scripts list
        if (_loading)
          const SliverFillRemaining(
            child: Center(
                child: CircularProgressIndicator(color: AppColors.primary)),
          )
        else if (_scripts.isEmpty)
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.description_outlined,
                      size: 64,
                      color: AppColors.textMuted.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'No scripts yet.\nTap + to create your first one.',
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: AppColors.textMuted, fontSize: 15, height: 1.6),
                  ),
                ],
              ),
            ),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => ScriptCard(
                script: _scripts[i],
                onTap: () async {
                  await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              ScriptEditorScreen(script: _scripts[i])));
                  _loadData();
                },
                onDelete: () => _deleteScript(_scripts[i]),
                onOpenCamera: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              CameraScreen(script: _scripts[i])));
                },
              ),
              childCount: _scripts.length,
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _buildLibraryTab(),
      const CameraScreen(),
      const OverlayLauncherScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _selectedTab == 0
          ? AppBar(
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.mic_rounded,
                        color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 8),
                  const Text('TikPrompter'),
                ],
              ),
              actions: [
                PopupMenuButton<String>(
                  color: AppColors.surface,
                  icon: const Icon(Icons.add_circle_outline_rounded,
                      color: AppColors.primary, size: 28),
                  onSelected: (v) {
                    if (v == 'new') _newScript();
                    if (v == 'import') _importTxt();
                    if (v == 'folder') _newFolder();
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'new',
                      child: ListTile(
                        leading: Icon(Icons.edit_note_rounded,
                            color: AppColors.primary),
                        title: Text('New Script',
                            style: TextStyle(color: AppColors.textPrimary)),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'import',
                      child: ListTile(
                        leading: Icon(Icons.upload_file_rounded,
                            color: AppColors.secondary),
                        title: Text('Import .txt',
                            style: TextStyle(color: AppColors.textPrimary)),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'folder',
                      child: ListTile(
                        leading: Icon(Icons.create_new_folder_rounded,
                            color: AppColors.accent),
                        title: Text('New Folder',
                            style: TextStyle(color: AppColors.textPrimary)),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : null,
      body: IndexedStack(
        index: _selectedTab,
        children: tabs,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.surfaceElevated)),
        ),
        child: NavigationBar(
          backgroundColor: AppColors.surface,
          selectedIndex: _selectedTab,
          onDestinationSelected: (i) => setState(() => _selectedTab = i),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.library_books_outlined),
              selectedIcon: Icon(Icons.library_books_rounded),
              label: 'Library',
            ),
            NavigationDestination(
              icon: Icon(Icons.videocam_outlined),
              selectedIcon: Icon(Icons.videocam_rounded),
              label: 'Camera',
            ),
            NavigationDestination(
              icon: Icon(Icons.picture_in_picture_alt_outlined),
              selectedIcon: Icon(Icons.picture_in_picture_alt_rounded),
              label: 'Overlay',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings_rounded),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

// Folder chips horizontal scroll row
class _FolderChipsRow extends StatelessWidget {
  final List<Folder> folders;
  final int? selectedFolderId;
  final ValueChanged<Folder> onFolderSelected;
  final VoidCallback onClearFolder;
  final VoidCallback onNewFolder;
  final ValueChanged<Folder> onDeleteFolder;

  const _FolderChipsRow({
    required this.folders,
    required this.selectedFolderId,
    required this.onFolderSelected,
    required this.onClearFolder,
    required this.onNewFolder,
    required this.onDeleteFolder,
  });

  @override
  Widget build(BuildContext context) {
    if (folders.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          ...folders.map((f) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onLongPress: () => onDeleteFolder(f),
                  child: FilterChip(
                    label: Text(f.name),
                    selected: selectedFolderId == f.id,
                    onSelected: (_) {
                      if (selectedFolderId == f.id) {
                        onClearFolder();
                      } else {
                        onFolderSelected(f);
                      }
                    },
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    checkmarkColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: selectedFolderId == f.id
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    backgroundColor: AppColors.surfaceElevated,
                    side: BorderSide(
                      color: selectedFolderId == f.id
                          ? AppColors.primary
                          : Colors.transparent,
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
