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
//     if (db != null) return db!;
//     db = await initDB('history.db');
//     return db!;
//   }
//
//   Future<Database> initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);
//     return await openDatabase(
//       path,
//       version: 3,
//       onCreate: createDB,
//       onUpgrade: updateDB,
//     );
//   }
//
//   Future<void> createDB(Database db, int version) async {
//     await db.execute('''
//     CREATE TABLE history(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       prompt TEXT,
//       response TEXT,
//       images TEXT,
//       meal TEXT,
//       createdAt TEXT
//     )
//     ''');
//   }
//
//   Future<void> updateDB(Database db, int oldVersion, int newVersion) async {
//     if (oldVersion < 2) {
//       await db.execute("ALTER TABLE history ADD COLUMN images TEXT");
//     }
//     if (oldVersion < 3) {
//       await db.execute("ALTER TABLE history ADD COLUMN meal TEXT");
//     }
//   }
//
//   Future<int> insert(Map<String, dynamic> data) async {
//     final db = await instance.database;
//     return await db.insert('history', data);
//   }
//
//   Future<int> delete(int id) async {
//     final db = await instance.database;
//     return await db.delete('history', where: 'id = ?', whereArgs: [id]);
//   }
//
//   Future<List<HistoryModel>> getHistoryData() async {
//     final db = await instance.database;
//     final result = await db.query('history', orderBy: 'id DESC');
//     return result.map((map) => HistoryModel.fromJson(map)).toList();
//   }
// }


import 'package:food/model/history_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper instance = DBHelper.init();
  static Database? db;
  DBHelper.init();

  Future<Database> get database async {
    if (db != null) return db!;
    db = await initDB('history.db');
    return db!;
  }

  // Future<Database> initDB(String filePath) async {
  //   final dbPath = await getDatabasesPath();
  //   final path = join(dbPath, filePath);
  //   return await openDatabase(
  //     path,
  //     version: 4, // bump version since we add a new column
  //     onCreate: createDB,
  //     onUpgrade: updateDB,
  //   );
  // }
  Future<Database> initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
      final path = join(dbPath, filePath);
    return await openDatabase(
      path,
      version: 4,
      onCreate: createDB,
      onUpgrade: updateDB,
    );
  }

  Future<void> createDB(Database db, int version) async {
    await db.execute('''
  CREATE TABLE history(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    prompt TEXT,
    response TEXT,
    images TEXT,
    meal TEXT,
    nutrition TEXT,
    createdAt TEXT
  )
  ''');
  }

  Future<void> updateDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute("ALTER TABLE history ADD COLUMN images TEXT");
    }
    if (oldVersion < 3) {
      await db.execute("ALTER TABLE history ADD COLUMN meal TEXT");
    }
    if (oldVersion < 4) {
      await db.execute("ALTER TABLE history ADD COLUMN nutrition TEXT");
    }
  }


  // Future<void> createDB(Database db, int version) async {
  //   await db.execute('''
  //   CREATE TABLE history(
  //     id INTEGER PRIMARY KEY AUTOINCREMENT,
  //     prompt TEXT,
  //     response TEXT,
  //     images TEXT,
  //     meal TEXT,
  //     nutrition TEXT,   -- added column
  //     createdAt TEXT
  //   )
  //   ''');
  // }

  // Future<void> updateDB(Database db, int oldVersion, int newVersion) async {
  //   if (oldVersion < 2) {
  //     await db.execute("ALTER TABLE history ADD COLUMN images TEXT");
  //   }
  //   if (oldVersion < 3) {
  //     await db.execute("ALTER TABLE history ADD COLUMN meal TEXT");
  //   }
  //   if (oldVersion < 4) {
  //     await db.execute("ALTER TABLE history ADD COLUMN nutrition TEXT");
  //   }
  // }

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
