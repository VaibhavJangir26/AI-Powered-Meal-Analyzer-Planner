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
      final wrapPrompt =
          '''
      you are a food analysis assistant analyze the provided meal and generate only the following information
• Meal Identification: Display the identified meal name and a short description.  
• Nutritional Breakdown: Show calories, protein, carbs, fat, fiber, and other nutrients.  
• Ingredients List: Display detected ingredients in the meal. 
      user prompt: $prompt
      ''';
      final parts = <Part>[
        TextPart(wrapPrompt),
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
        images: images.isEmpty ? null : images.join(","),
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
