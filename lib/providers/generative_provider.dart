// // import 'dart:io';
// // import 'package:flutter/foundation.dart';
// // import 'package:google_generative_ai/google_generative_ai.dart';
// // import 'package:mime/mime.dart';
// // import '../model/enviroment_model.dart';
// // import '../others/flutter_toast.dart';
// //
// // class GenerativeProvider extends ChangeNotifier {
// //
// //   final GenerativeModel geminiModel = GenerativeModel(
// //     model: "gemini-1.5-flash",
// //     apiKey: EnvironmentVariable.googleApiUrl,
// //   );
// //
// //   bool _isLoading = false;
// //   bool get isLoading => _isLoading;
// //
// //   String? genResponse;
// //   String? get responseText => genResponse;
// //
// //   set resText(String? value) {
// //     genResponse = value;
// //     notifyListeners();
// //   }
// //
// //   Future<void> generatePlanFood({required String prompt, required List<String> images}) async {
// //     if (prompt.isEmpty) {
// //       FlutterToast.showToast("please enter the prompt");
// //       return;
// //     }
// //
// //     _isLoading = true;
// //     genResponse = null;
// //     notifyListeners();
// //
// //     try {
// //       final parts = <Part>[
// //         TextPart(prompt),
// //         for (final path in images)
// //           DataPart(
// //             lookupMimeType(path) ?? 'image/jpeg',
// //             await File(path).readAsBytes(),
// //           ),
// //       ];
// //
// //       final content = [Content.multi(parts)];
// //       final response = await geminiModel.generateContent(content);
// //
// //       genResponse = response.text ?? "no response";
// //     } catch (e) {
// //       FlutterToast.showToast("error $e");
// //       if (kDebugMode) print(e);
// //       genResponse = "error $e";
// //     } finally {
// //       _isLoading = false;
// //       notifyListeners();
// //     }
// //   }
// //
// // }
//
// import 'dart:io';
// import 'package:flutter/foundation.dart';
// import 'package:food/others/db_helper.dart';
// import 'package:google_generative_ai/google_generative_ai.dart';
// import 'package:mime/mime.dart';
// import '../model/enviroment_model.dart';
// import '../others/flutter_toast.dart';
// import '../db/history_db_helper.dart';
// import '../model/history_model.dart';
//
// class GenerativeProvider extends ChangeNotifier {
//   final GenerativeModel geminiModel = GenerativeModel(
//     model: "gemini-1.5-flash",
//     apiKey: EnvironmentVariable.googleApiUrl,
//   );
//
//   bool _isLoading = false;
//   bool get isLoading => _isLoading;
//
//   String? genResponse;
//   String? get responseText => genResponse;
//
//   set resText(String? value) {
//     genResponse = value;
//     notifyListeners();
//   }
//
//   Future<void> generatePlanFood({
//     required String prompt,
//     required List<String> images,
//   }) async {
//     if (prompt.isEmpty) {
//       FlutterToast.showToast("please enter the prompt");
//       return;
//     }
//
//     _isLoading = true;
//     genResponse = null;
//     notifyListeners();
//
//     try {
//       final parts = <Part>[
//         TextPart(prompt),
//         for (final path in images)
//           DataPart(
//             lookupMimeType(path) ?? 'image/jpeg',
//             await File(path).readAsBytes(),
//           ),
//       ];
//
//       final content = [Content.multi(parts)];
//       final response = await geminiModel.generateContent(content);
//
//       genResponse = response.text ?? "no response";
//
//       // ✅ Save to history
//       final history = HistoryModel(
//         id: null,
//         prompt: prompt,
//         response: genResponse!,
//         createdAt: DateTime.now().toIso8601String(),
//       );
//       await DBHelper.instance.insert(history);
//
//     } catch (e) {
//       FlutterToast.showToast("error $e");
//       if (kDebugMode) print(e);
//       genResponse = "error $e";
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }


import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:mime/mime.dart';
import '../model/enviroment_model.dart';
import '../others/flutter_toast.dart';
import '../others/db_helper.dart';
import '../model/history_model.dart';

class GenerativeProvider extends ChangeNotifier {
  final GenerativeModel geminiModel = GenerativeModel(
    model: "gemini-1.5-flash",
    apiKey: EnvironmentVariable.googleApiUrl,
  );

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? genResponse;
  String? get responseText => genResponse;

  set resText(String? value) {
    genResponse = value;
    notifyListeners();
  }

  Future<String?> generatePlanFood({
    required String prompt,
    required List<String> images,
  }) async {
    if (prompt.isEmpty) {
      FlutterToast.showToast("please enter the prompt");
      return null;
    }

    _isLoading = true;
    genResponse = null;
    notifyListeners();

    try {
      final parts = <Part>[
        TextPart(prompt),
        for (final path in images)
          DataPart(
            lookupMimeType(path) ?? 'image/jpeg',
            await File(path).readAsBytes(),
          ),
      ];

      final content = [Content.multi(parts)];
      final response = await geminiModel.generateContent(content);

      genResponse = response.text ?? "no response";

      final history = HistoryModel(
        id: 0,
        prompt: prompt,
        response: genResponse!,
        images: images.isEmpty ? null : images.join(","), // save images as CSV string
        createdAt: DateTime.now(),
      );
      await DBHelper.instance.insert(history.toJson());

      return genResponse;
    } catch (e) {
      FlutterToast.showToast("error $e");
      if (kDebugMode) print(e);
      genResponse = "error $e";
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
