import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/script.dart';
import '../models/folder.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  DatabaseService._internal();

  static Database? _db;

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tikprompter.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE folders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE scripts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        folder_id INTEGER,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (folder_id) REFERENCES folders(id) ON DELETE SET NULL
      )
    ''');

    await db.execute(
        'CREATE INDEX idx_scripts_folder ON scripts(folder_id)');
    await db.execute(
        'CREATE INDEX idx_scripts_title ON scripts(title COLLATE NOCASE)');
  }

  // ── Scripts ──────────────────────────────────────────────────────────────

  Future<int> insertScript(Script script) async {
    final db = await database;
    final map = script.toMap()..remove('id');
    return db.insert('scripts', map);
  }

  Future<void> updateScript(Script script) async {
    final db = await database;
    await db.update(
      'scripts',
      script.toMap(),
      where: 'id = ?',
      whereArgs: [script.id],
    );
  }

  Future<void> deleteScript(int id) async {
    final db = await database;
    await db.delete('scripts', where: 'id = ?', whereArgs: [id]);
  }

  Future<Script?> getScript(int id) async {
    final db = await database;
    final rows = await db.query('scripts', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : Script.fromMap(rows.first);
  }

  Future<List<Script>> getAllScripts() async {
    final db = await database;
    final rows =
        await db.query('scripts', orderBy: 'updated_at DESC');
    return rows.map(Script.fromMap).toList();
  }

  Future<List<Script>> searchScripts(String query) async {
    final db = await database;
    final rows = await db.query(
      'scripts',
      where: 'title LIKE ?',
      whereArgs: ['%$query%'],
      orderBy: 'updated_at DESC',
    );
    return rows.map(Script.fromMap).toList();
  }

  Future<List<Script>> getScriptsByFolder(int folderId) async {
    final db = await database;
    final rows = await db.query(
      'scripts',
      where: 'folder_id = ?',
      whereArgs: [folderId],
      orderBy: 'updated_at DESC',
    );
    return rows.map(Script.fromMap).toList();
  }

  Future<List<Script>> getUnfiledScripts() async {
    final db = await database;
    final rows = await db.query(
      'scripts',
      where: 'folder_id IS NULL',
      orderBy: 'updated_at DESC',
    );
    return rows.map(Script.fromMap).toList();
  }

  // ── Folders ───────────────────────────────────────────────────────────────

  Future<int> insertFolder(Folder folder) async {
    final db = await database;
    final map = folder.toMap()..remove('id');
    return db.insert('folders', map);
  }

  Future<void> updateFolder(Folder folder) async {
    final db = await database;
    await db.update(
      'folders',
      folder.toMap(),
      where: 'id = ?',
      whereArgs: [folder.id],
    );
  }

  Future<void> deleteFolder(int id) async {
    final db = await database;
    // Scripts in folder become unfiled (FK ON DELETE SET NULL)
    await db.delete('folders', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Folder>> getAllFolders() async {
    final db = await database;
    final rows = await db.query('folders', orderBy: 'name ASC');
    return rows.map(Folder.fromMap).toList();
  }

  Future<int> scriptCountInFolder(int folderId) async {
    final db = await database;
    final result = await db.rawQuery(
        'SELECT COUNT(*) as c FROM scripts WHERE folder_id = ?', [folderId]);
    return (result.first['c'] as int?) ?? 0;
  }
}
