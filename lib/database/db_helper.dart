import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // SINGLETON BENAR
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  // GET DATABASE
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // INIT DB
  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'cuanly.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  // CREATE TABLE
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT,
        category TEXT,
        amount REAL,
        date TEXT,
        note TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE goals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        target REAL,
        current REAL,
        deadline TEXT
      )
    ''');
  }

  // UPGRADE DB
  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE goals (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          target REAL,
          current REAL,
          deadline TEXT
        )
      ''');
    }
  }

  // CRUD TRANSAKSI
  Future<int> insertTransaksi(Map<String, dynamic> data) async {
    final db = await database;
    return db.insert('transaksi', data);
  }

  Future<List<Map<String, dynamic>>> getTransaksi() async {
    final db = await database;
    return db.query('transaksi', orderBy: "date DESC");
  }

  Future<int> updateTransaksi(int id, Map<String, dynamic> data) async {
    final db = await database;
    return db.update('transaksi', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteTransaksi(int id) async {
    final db = await database;
    return db.delete('transaksi', where: 'id = ?', whereArgs: [id]);
  }

  // CRUD GOALS
  Future<int> insertGoal(Map<String, dynamic> data) async {
    final db = await database;
    return db.insert('goals', data);
  }

  Future<List<Map<String, dynamic>>> getGoals() async {
    final db = await database;
    return db.query('goals');
  }

  Future<int> updateGoal(int id, Map<String, dynamic> data) async {
    final db = await database;
    return db.update('goals', data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteGoal(int id) async {
    final db = await database;
    return db.delete('goals', where: 'id = ?', whereArgs: [id]);
  }
}
