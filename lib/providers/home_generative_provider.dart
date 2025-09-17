import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:mime/mime.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../model/enviroment_model.dart';
import '../others/flutter_toast.dart';
import 'history_provider.dart';

class HomeGenerativeProvider extends ChangeNotifier {
  final GenerativeModel geminiModel = GenerativeModel(
    model: "gemini-1.5-flash",
    apiKey: EnvironmentVariable.googleApiUrl,
  );

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _genResponse;
  String? get responseText => _genResponse;

  void resetResponse() {
    _genResponse = null;
    notifyListeners();
  }

  Future<String?> generatePlanFood({
    required String prompt,
    required List<String> images,
    required HistoryProvider historyProvider,
  }) async {
    if (prompt.isEmpty) {
      FlutterToast.showToast("please enter the prompt");
      return null;
    }

    _isLoading = true;
    _genResponse = null;
    notifyListeners();

    try {
      final wrapPrompt = '''
you are a food analysis assistant analyze the provided meal and generate ONLY the following information:
• Meal Identification: Meal name + short description  
• Nutritional Breakdown: Calories, protein, carbs, fat, fiber, other nutrients  
• Ingredients List: Detected ingredients  

User prompt: $prompt
      ''';

      final parts = <Part>[
        TextPart(wrapPrompt),
        for (final path in images)
          DataPart(
            lookupMimeType(path) ?? 'image/jpeg',
            await File(path).readAsBytes(),
          ),
      ];

      final response = await geminiModel.generateContent([Content.multi(parts)]);
      _genResponse = response.text ?? "no response generated";
      if (_genResponse != null && _genResponse!.isNotEmpty) {
        await historyProvider.addToHistory(
          prompt,
          _genResponse!,
          images: images.isEmpty ? null : images.join(","),
        );
      }
      notifyListeners();
      return _genResponse;
    } catch (e) {
      FlutterToast.showToast("error $e");
      if (kDebugMode) print("error $e");
      _genResponse = "error $e";
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
