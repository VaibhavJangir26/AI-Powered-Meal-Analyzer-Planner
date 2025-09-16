import 'package:flutter/material.dart';
import 'package:food/model/history_model.dart';
import '../others/db_helper.dart';

class HistoryProvider extends ChangeNotifier {
  List<HistoryModel> history = [];
  List<HistoryModel> get his => history;

  Future<void> getHistory() async {
    final dbMessages = await DBHelper.instance.getHistoryData();
    final seen = <String>{};
    history = dbMessages
        .where((msg) {
          final key =
              "${msg.prompt.trim()}|${msg.response?.trim() ?? ""}|${msg.images ?? ""}";
          if (seen.contains(key)) {
            return false;
          } else {
            seen.add(key);
            return true;
          }
        })
    .map((msg) {
          if (msg.images != null && msg.images!.isNotEmpty) {
            final cleanedImages = msg.images!
                .split(",")
                .map((e) => e.trim())
                .toSet()
                .join(",");
            return msg.copyWith(images: cleanedImages);
          }
          return msg;
        })
        .toList();

    notifyListeners();
  }

  // Future<void> addToHistory(
  //   String prompt,
  //   String response, {
  //   String? images,
  //   MealModel? meal,
  // }) async {
  //   final message = HistoryModel(
  //     id: 0,
  //     prompt: prompt.trim(),
  //     response: response.trim(),
  //     images: images,
  //     createdAt: DateTime.now(),
  //     meal: meal,
  //   );
  //
  //   await DBHelper.instance.insert(message.toJson());
  //   await getHistory();
  // }

  // Future<void> addToHistory(
  //     String prompt,
  //     String response, {
  //       String? images,
  //       MealModel? meal,
  //       Nutrition? nutrition,
  //     }) async {
  //   final message = HistoryModel(
  //     id: 0,
  //     prompt: prompt.trim(),
  //     response: response.trim(),
  //     images: images,
  //     createdAt: DateTime.now(),
  //     meal: meal,
  //     nutrition: nutrition,
  //   );
  //
  //   await DBHelper.instance.insert(message.toJson());
  //   await getHistory();
  // }

  Future<void> addToHistory(
      String prompt,
      String response, {
        String? images,
      }) async {
    final message = HistoryModel(
      id: 0,
      prompt: prompt.trim(),
      response: response.trim(),
      images: images,
      createdAt: DateTime.now(),
    );

    await DBHelper.instance.insert(message.toJson());
    await getHistory();
  }


  Future<void> deleteHistory(int id) async {
    await DBHelper.instance.delete(id);
    await getHistory();
  }

  Future<void> deleteAllHistory() async {
    final db = await DBHelper.instance.database;
    await db.delete('history');
    await getHistory();
  }
}
