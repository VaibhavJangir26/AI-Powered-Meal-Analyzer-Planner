import 'dart:io';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../model/meal_model.dart';
import '../model/nutrition_model.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_text.dart';

class HistoryDetailScreen extends StatelessWidget {
  final MealModel meal;
  const HistoryDetailScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final nutrition = meal.nutrition;

    return Scaffold(
      appBar: CustomAppBar(
        title: "Meal Details",
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              final shareText = """
${meal.mealName ?? "Meal"}  
${meal.description ?? ""}

Calories: ${nutrition?.calories ?? 0} kcal
Protein: ${nutrition?.protein ?? 0}g
Carbs: ${nutrition?.carbs ?? 0}g
Fat: ${nutrition?.fat ?? 0}g
Fiber: ${nutrition?.fiber ?? 0}g

Ingredients: ${meal.ingredients?.join(", ") ?? ""}
""";
              await Share.share(shareText);
            },
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Meal image
              if (meal.imagesPath != null && meal.imagesPath!.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(meal.imagesPath!.first),
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 12),

              // Meal title + desc
              CustomText(
                text: meal.mealName ?? "Meal",
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              if (meal.description != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(meal.description!),
                ),
              const SizedBox(height: 16),

              // Nutrition section
              CustomText(
                text: "Nutrition",
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 12),
              if (nutrition != null) _buildNutritionChart(nutrition),
              const SizedBox(height: 12),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  if (nutrition?.fiber != null)
                    _nutrientCard("Fiber", "${nutrition!.fiber}g"),
                  if (nutrition?.otherNutrients?["sugar"] != null)
                    _nutrientCard("Sugar", "${nutrition!.otherNutrients!["sugar"]}g"),
                  if (nutrition?.otherNutrients?["sodium"] != null)
                    _nutrientCard("Sodium", "${nutrition!.otherNutrients!["sodium"]}mg"),
                ],
              ),

              const SizedBox(height: 20),
              CustomText(
                text: "Ingredients",
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 8),
              if (meal.ingredients != null && meal.ingredients!.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: meal.ingredients!
                      .map((ing) => Text("• $ing"))
                      .toList(),
                )
              else
                const Text("No ingredients found"),

              const SizedBox(height: 20),
              if (meal.createdAt != null)
                Text(
                  "Created at: ${DateFormat("yyyy-MM-dd, HH:mm a").format(meal.createdAt!)}",
                  style: const TextStyle(color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNutritionChart(Nutrition nutrition) {
    final values = {
      "Protein": nutrition.protein ?? 0,
      "Carbs": nutrition.carbs ?? 0,
      "Fat": nutrition.fat ?? 0,
    };

    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          barGroups: values.entries.map((entry) {
            return BarChartGroupData(
              x: entry.key.hashCode,
              barRods: [
                BarChartRodData(
                  toY: entry.value,
                  color: entry.key == "Protein"
                      ? Colors.green
                      : entry.key == "Carbs"
                      ? Colors.blue
                      : Colors.orange,
                  width: 20,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            );
          }).toList(),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 28),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final entry = values.keys.firstWhere(
                        (k) => k.hashCode == value.toInt(),
                    orElse: () => "",
                  );
                  return Text(entry);
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }

  Widget _nutrientCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}
