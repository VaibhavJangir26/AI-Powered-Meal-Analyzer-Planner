import 'package:flutter/material.dart';

class MealPlanProvider extends ChangeNotifier {
  double calories = 2000;
  String healthGoal = "weight loss";
  List<String> restrictions = [];
  List<String> cuisines = [];
  int mealPerDay = 3;
  List<String> mealTypes = [];

  void updateCalories(double value) {
    calories = value;
    notifyListeners();
  }

  void toggleRestriction(String restriction) {
    restrictions.contains(restriction)
        ? restrictions.remove(restriction)
        : restrictions.add(restriction);
    notifyListeners();
  }

  void setHealthGoal(String goal) {
    healthGoal = goal;
    notifyListeners();
  }

  void toggleCuisine(String cuisine) {
    cuisines.contains(cuisine)
        ? cuisines.remove(cuisine)
        : cuisines.add(cuisine);
    notifyListeners();
  }

  void incrementMeals() {
    if (mealPerDay < 8) {
      mealPerDay++;
      notifyListeners();
    }
  }

  void decrementMeals() {
    if (mealPerDay > 1) {
      mealPerDay--;
      notifyListeners();
    }
  }

  void toggleMealType(String type) {
    mealTypes.contains(type) ? mealTypes.remove(type) : mealTypes.add(type);
    notifyListeners();
  }

  void resetAll() {
    calories = 2000;
    healthGoal = "weight loss";
    restrictions = [];
    cuisines = [];
    mealPerDay = 3;
    mealTypes = [];
    notifyListeners();
  }

}
