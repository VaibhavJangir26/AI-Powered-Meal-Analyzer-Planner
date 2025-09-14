
import 'nutrition_model.dart';

class MealModel {
  final String? id;
  final String? mealName;
  final String? description;
  final List<String>? imagesPath;
  final Nutrition? nutrition;
  final List<String>? ingredients;
  final DateTime? createdAt;

  MealModel({
    this.id,
    this.mealName,
    this.description,
    this.imagesPath,
    this.nutrition,
    this.ingredients,
    this.createdAt,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] ?? '',
      mealName: json['mealName'] ?? '',
      description: json['description'] ?? '',
      imagesPath: json['imagePath'] ?? '',
      nutrition: Nutrition.fromJson(json['nutrition']),
      ingredients: List<String>.from(json['ingredients'] ?? []),
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mealName': mealName,
      'description': description,
      'imagePath': imagesPath,
      'nutrition': nutrition?.toJson(),
      'ingredients': ingredients,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}


