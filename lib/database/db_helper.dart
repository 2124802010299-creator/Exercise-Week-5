import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/week5s.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('week5s.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 2, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    print('ℹ️ Creating new database version $version...'); // LOG
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE week5s (
        id $idType,
        title $textType,
        content $textType,
        createdAt $textType,
        updatedAt $textType
      )
    ''');
    print('✅ Table notes created successfully.'); // LOG
  }

  // CREATE
  Future<int> create(Note note) async {
    final db = await database;
    final id = await db.insert(
      'week5s',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    print('✅ Note created with ID: $id. Title: ${note.title}'); // LOG
    return id;
  }

  // READ ALL
  Future<List<Note>> readAll() async {
    final db = await database;
    final maps = await db.query('week5s', orderBy: 'updatedAt DESC');
    print('🔍 Found ${maps.length} records in DB.'); // LOG

    return maps.map((json) => Note.fromMap(json)).toList();
  }

  // UPDATE và DELETE không thay đổi
  Future<int> update(Note week) async {
    final db = await database;
    return await db.update(
      'week5s',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [week.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete('week5s', where: 'id = ?', whereArgs: [id]);
  }
}
