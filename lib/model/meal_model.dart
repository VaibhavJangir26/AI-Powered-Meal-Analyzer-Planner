import 'nutrition_model.dart';

class MealModel {
  final String? id;
  final String? mealName;
  final String? description;
  final List<String>? imagesPath;
  final Nutrition? nutrition;
  final List<String>? ingredients;
  final int? dailyCalories;
  final List<String>? dietaryRestrictions;
  final String? healthGoal;
  final List<String>? cuisinePreferences;
  final int? mealsPerDay;
  final DateTime? createdAt;

  MealModel({
    this.id,
    this.mealName,
    this.description,
    this.imagesPath,
    this.nutrition,
    this.ingredients,
    this.dailyCalories,
    this.dietaryRestrictions,
    this.healthGoal,
    this.cuisinePreferences,
    this.mealsPerDay,
    this.createdAt,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] ?? '',
      mealName: json['mealName'] ?? '',
      description: json['description'] ?? '',
      imagesPath: (json['imagesPath'] as List?)?.map((e) => e.toString()).toList(),
      nutrition: json['nutrition'] != null ? Nutrition.fromJson(json['nutrition']) : null,
      ingredients: List<String>.from(json['ingredients'] ?? []),
      dailyCalories: json['dailyCalories'],
      dietaryRestrictions: List<String>.from(json['dietaryRestrictions'] ?? []),
      healthGoal: json['healthGoal'],
      cuisinePreferences: List<String>.from(json['cuisinePreferences'] ?? []),
      mealsPerDay: json['mealsPerDay'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mealName': mealName,
      'description': description,
      'imagesPath': imagesPath,
      'nutrition': nutrition?.toJson(),
      'ingredients': ingredients,
      'dailyCalories': dailyCalories,
      'dietaryRestrictions': dietaryRestrictions,
      'healthGoal': healthGoal,
      'cuisinePreferences': cuisinePreferences,
      'mealsPerDay': mealsPerDay,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
