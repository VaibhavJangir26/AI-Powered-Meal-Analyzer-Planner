// class HistoryModel {
//   final int id;
//   final String prompt;
//   final String? response;
//   final String? images;
//
//   final DateTime? createdAt;
//
//   HistoryModel({
//     required this.id,
//     required this.prompt,
//     this.response,
//     this.images,
//     this.createdAt,
//   });
//
//   factory HistoryModel.fromJson(Map<String, dynamic> json) {
//     final idValue = json['id'];
//     final parsedId = idValue is int
//         ? idValue
//         : (idValue != null ? int.tryParse(idValue.toString()) ?? 0 : 0);
//
//     final createdAtRaw = json['createdAt'];
//     final parsedCreatedAt = (createdAtRaw == null || createdAtRaw == '')
//         ? null
//         : DateTime.tryParse(createdAtRaw.toString());
//
//     return HistoryModel(
//       id: parsedId,
//       prompt: json['prompt']?.toString() ?? '',
//       response: json['response']?.toString(),
//       images: json['images']?.toString(),
//       createdAt: parsedCreatedAt,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id == 0 ? null : id,
//       'prompt': prompt,
//       'response': response,
//       'images': images,
//       'createdAt': createdAt?.toIso8601String(),
//     };
//   }
//
//   HistoryModel copyWith({
//     int? id,
//     String? prompt,
//     String? response,
//     String? images,
//     DateTime? createdAt,
//   }) {
//     return HistoryModel(
//       id: id ?? this.id,
//       prompt: prompt ?? this.prompt,
//       response: response ?? this.response,
//       images: images ?? this.images,
//       createdAt: createdAt ?? this.createdAt,
//     );
//   }
//
//   List<String> get imageList {
//     if (images == null) return [];
//     return images!
//         .split(',')
//         .map((e) => e.trim())
//         .where((e) => e.isNotEmpty)
//         .toSet()
//         .toList();
//   }
//
//   @override
//   bool operator ==(Object other) {
//     if (identical(this, other)) return true;
//     return other is HistoryModel &&
//         prompt == other.prompt &&
//         (response ?? '') == (other.response ?? '') &&
//         (images ?? '') == (other.images ?? '');
//   }
//
//   @override
//   int get hashCode =>
//       prompt.hashCode ^ (response ?? '').hashCode ^ (images ?? '').hashCode;
//
//   @override
//   String toString() {
//     return 'HistoryModel(id: $id, prompt: $prompt, response: ${response?.substring(0, (response?.length ?? 0).clamp(0, 40))}, images: $images, createdAt: $createdAt)';
//   }
// }

import 'dart:convert';
import 'package:food/model/meal_model.dart';

class HistoryModel {
  final int id;
  final String prompt;
  final String? response;
  final String? images;
  final MealModel? meal;
  final DateTime? createdAt;

  HistoryModel({
    required this.id,
    required this.prompt,
    this.response,
    this.images,
    this.meal,
    this.createdAt,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    final idValue = json['id'];
    final parsedId = idValue is int
        ? idValue
        : (idValue != null ? int.tryParse(idValue.toString()) ?? 0 : 0);

    final createdAtRaw = json['createdAt'];
    final parsedCreatedAt = (createdAtRaw == null || createdAtRaw == '')
        ? null
        : DateTime.tryParse(createdAtRaw.toString());

    MealModel? parsedMeal;
    if (json['meal'] != null && json['meal'].toString().isNotEmpty) {
      try {
        parsedMeal = MealModel.fromJson(
          json['meal'] is String
              ? jsonDecode(json['meal'])
              : Map<String, dynamic>.from(json['meal']),
        );
      } catch (_) {
        parsedMeal = null;
      }
    }

    return HistoryModel(
      id: parsedId,
      prompt: json['prompt']?.toString() ?? '',
      response: json['response']?.toString(),
      images: json['images']?.toString(),
      meal: parsedMeal, // NEW
      createdAt: parsedCreatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id == 0 ? null : id,
      'prompt': prompt,
      'response': response,
      'images': images,
      'meal': meal != null ? jsonEncode(meal!.toJson()) : null, // NEW
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  HistoryModel copyWith({
    int? id,
    String? prompt,
    String? response,
    String? images,
    MealModel? meal, // NEW
    DateTime? createdAt,
  }) {
    return HistoryModel(
      id: id ?? this.id,
      prompt: prompt ?? this.prompt,
      response: response ?? this.response,
      images: images ?? this.images,
      meal: meal ?? this.meal, // NEW
      createdAt: createdAt ?? this.createdAt,
    );
  }

  List<String> get imageList {
    if (images == null) return [];
    return images!
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HistoryModel &&
        prompt == other.prompt &&
        (response ?? '') == (other.response ?? '') &&
        (images ?? '') == (other.images ?? '') &&
        meal == other.meal; // NEW
  }

  @override
  int get hashCode =>
      prompt.hashCode ^ (response ?? '').hashCode ^ (images ?? '').hashCode ^ (meal?.hashCode ?? 0);

  @override
  String toString() {
    return 'HistoryModel(id: $id, prompt: $prompt, response: ${response?.substring(0, (response?.length ?? 0).clamp(0, 40))}, images: $images, meal: $meal, createdAt: $createdAt)';
  }
}
