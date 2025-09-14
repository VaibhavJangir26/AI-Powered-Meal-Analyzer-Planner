// import 'package:flutter/material.dart';
// import 'package:food/model/history_model.dart';
// import '../others/db_helper.dart';
//
// class HistoryProvider extends ChangeNotifier {
//   List<HistoryModel> _messages = [];
//   List<HistoryModel> get messages => _messages;
//
//   Future<void> loadMessages() async {
//     _messages = await DBHelper.instance.getHistoryData(); // ✅ use DBHelper
//     notifyListeners();
//   }
//
//   Future<void> addMessage(String prompt, String response) async {
//     final message = HistoryModel(
//       id: 0,
//       prompt: prompt,
//       response: response,
//       createdAt: DateTime.now(),
//     );
//
//     await DBHelper.instance.insert(message.toJson()); // ✅ save to DB
//     await loadMessages(); // refresh list
//   }
//
//   Future<void> deleteMessage(int id) async {
//     await DBHelper.instance.delete(id);
//     await loadMessages(); // refresh list after delete
//   }
//
//   Future<void> clearAllMessages() async {
//     final db = await DBHelper.instance.database;
//     await db.delete('history'); // remove all records
//     await loadMessages();       // refresh state
//   }
//
//
// }

import 'package:flutter/material.dart';
import 'package:food/model/history_model.dart';
import '../others/db_helper.dart';

class HistoryProvider extends ChangeNotifier {
  List<HistoryModel> _messages = [];
  List<HistoryModel> get messages => _messages;

  Future<void> loadMessages() async {
    _messages = await DBHelper.instance.getHistoryData();
    notifyListeners();
  }

  Future<void> addMessage(String prompt, String response, {String? images}) async {
    final message = HistoryModel(
      id: 0,
      prompt: prompt,
      response: response,
      images: images,
      createdAt: DateTime.now(),
    );

    await DBHelper.instance.insert(message.toJson());
    await loadMessages();
  }

  Future<void> deleteMessage(int id) async {
    await DBHelper.instance.delete(id);
    await loadMessages();
  }

  Future<void> clearAllMessages() async {
    final db = await DBHelper.instance.database;
    await db.delete('history');
    await loadMessages();
  }
}
