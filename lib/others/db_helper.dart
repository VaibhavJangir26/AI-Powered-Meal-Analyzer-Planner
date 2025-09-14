// import 'package:food/model/history_model.dart';
// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart';
//
// class DBHelper {
//   static final DBHelper instance = DBHelper.init();
//   static Database? db;
//   DBHelper.init();
//
//   Future<Database> get database async {
//     if (db != null) {
//       return db!;
//     }
//     final myDB = await initDB('history.db');
//     return myDB!;
//   }
//
//   Future<Database?> initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);
//     return await openDatabase(path, version: 1, onCreate: createDB);
//   }
//
//   Future<void> createDB(Database db, int version) async {
//     await db.execute('''
//     CREATE TABLE history(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       prompt TEXT,
//       createdAt TEXT,
//       response TEXT
//     )
//     ''');
//   }
//
//   Future<int> insert(Map<String, dynamic> data) async {
//     final db = await instance.database;
//     return await db.insert('history', data); // ✅ fixed table name
//   }
//
//   Future<int> delete(int id) async {
//     final db = await instance.database;
//     return await db.delete('history', where: 'id = ?', whereArgs: [id]); // ✅ fixed where
//   }
//
//   Future<List<HistoryModel>> getHistoryData() async {
//     final db = await instance.database;
//     final result = await db.query('history', orderBy: 'id DESC'); // ✅ fixed table name
//     return result.map((map) => HistoryModel.fromJson(map)).toList();
//   }
// }

import 'package:food/model/history_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instance = DBHelper.init();
  static Database? _db;
  DBHelper.init();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB('history.db');
    return _db!;
  }

  Future<Database> initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 2, onCreate: createDB, onUpgrade: upgradeDB);
  }

  Future<void> createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE history(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      prompt TEXT,
      response TEXT,
      images TEXT,
      createdAt TEXT
    )
    ''');
  }

  Future<void> upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute("ALTER TABLE history ADD COLUMN images TEXT");
    }
  }

  Future<int> insert(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('history', data);
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete('history', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<HistoryModel>> getHistoryData() async {
    final db = await instance.database;
    final result = await db.query('history', orderBy: 'id DESC');
    return result.map((map) => HistoryModel.fromJson(map)).toList();
  }
}
