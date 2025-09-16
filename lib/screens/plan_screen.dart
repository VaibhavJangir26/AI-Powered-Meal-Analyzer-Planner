import 'package:flutter/material.dart';
import 'package:food/widgets/custom_app_bar.dart';
import 'package:food/widgets/custom_text.dart';
import 'package:provider/provider.dart';
import '../model/meal_model.dart';
import '../others/flutter_toast.dart';
import '../providers/generative_provider.dart';
import '../providers/history_provider.dart';
import '../providers/meal_provider.dart';

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key});

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  final mealDescCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Meal Planning"),
      body: Consumer<MealPlanProvider>(
        builder: (context, provider, _) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                const Text("Daily Calorie Target"),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.orange,
                    inactiveTrackColor: Colors.grey.shade300,
                    thumbColor: Colors.deepOrange,
                    valueIndicatorColor: Colors.orange,
                  ),
                  child: Slider(
                    value: provider.calories,
                    min: 1000,
                    max: 4000,
                    divisions: 30,
                    autofocus: true,
                    label: provider.calories.round().toString(),
                    onChanged: provider.updateCalories,
                  ),
                ),

                CustomText(
                  text: "Calories: ${provider.calories.round()}",
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),

                const SizedBox(height: 20),
                const Text("Dietary Restrictions"),
                Wrap(
                  spacing: 10,
                  children:
                      [
                        "Vegetarian",
                        "Vegan",
                        "Gluten-Free",
                        "Keto",
                        "Paleo",
                        "Dairy-Free",
                        "Nut-Free",
                      ].map((item) {
                        return ChoiceChip(
                          label: Text(item),
                          selected: provider.restrictions.contains(item),
                          onSelected: (_) => provider.toggleRestriction(item),
                        );
                      }).toList(),
                ),

                const SizedBox(height: 20),
                const Text("Health Goal"),
                Wrap(
                  spacing: 10,
                  children:
                      [
                        "Weight Loss",
                        "Muscle Gain",
                        "Maintenance",
                        "Energy Boost",
                      ].map((goal) {
                        return ChoiceChip(
                          label: Text(goal),
                          selected: provider.healthGoal == goal.toLowerCase(),
                          onSelected: (_) =>
                              provider.setHealthGoal(goal.toLowerCase()),
                        );
                      }).toList(),
                ),

                const SizedBox(height: 20),
                const Text("Cuisine Preferences"),
                Wrap(
                  spacing: 10,
                  children:
                      [
                        "Italian",
                        "Asian",
                        "Mediterranean",
                        "Mexican",
                        "Indian",
                        "Middle Eastern",
                        "American",
                      ].map((cuisine) {
                        return ChoiceChip(
                          label: Text(cuisine),
                          selected: provider.cuisines.contains(cuisine),
                          onSelected: (_) => provider.toggleCuisine(cuisine),
                        );
                      }).toList(),
                ),

                const SizedBox(height: 20),
                const Text("Meal Types"),
                Wrap(
                  spacing: 10,
                  children: ["Breakfast", "Lunch", "Dinner", "Snacks"].map((
                    type,
                  ) {
                    return ChoiceChip(
                      label: Text(type),
                      selected: provider.mealTypes.contains(type),
                      onSelected: (_) => provider.toggleMealType(type),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),
                const Text("Number of Meals per Day"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      provider.mealPerDay.toString(),
                      style: const TextStyle(fontSize: 18),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.remove_circle,
                            color: Colors.redAccent,
                          ),
                          onPressed: provider.decrementMeals,
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.add_circle,
                            color: Colors.green,
                          ),
                          onPressed: provider.incrementMeals,
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                CustomText(
                  text: "Meal Description",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                TextFormField(
                  controller: mealDescCtrl,
                  enableSuggestions: true,
                  autofocus: true,
                  autocorrect: true,
                  maxLines: 5,
                  minLines: 1,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    hintText: "Enter Meal Description",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        mealDescCtrl.clear();
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    if (mealDescCtrl.text.isEmpty) {
                      FlutterToast.showToast(
                        "please enter the meal description",
                      );
                      return;
                    }
                    final genProvider = Provider.of<GenerativeProvider>(
                      context,
                      listen: false,
                    );
                    final historyProvider = Provider.of<HistoryProvider>(
                      context,
                      listen: false,
                    );
                    final prompt =
                        """
Generate a meal plan:
- Calories: ${provider.calories.round()}
- Goal: ${provider.healthGoal}
- Restrictions: ${provider.restrictions.join(", ")}
- Cuisines: ${provider.cuisines.join(", ")}
- Meals per day: ${provider.mealPerDay}
- Meal types: ${provider.mealTypes.join(", ")}
""";
                    final res = await genProvider.generatePlanFood(
                      prompt: "$prompt\n\n${mealDescCtrl.text}",
                      images: [],
                    );
                    if (res != null && res.isNotEmpty) {
                      await historyProvider.addToHistory(
                        prompt,
                        res,
                      );
                      showGenBottomSheet(context, provider, res);
                    }
                  },
                  child: Consumer<GenerativeProvider>(
                    builder: (context, genProvider, _) {
                      return genProvider.isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                          : CustomText(
                              text: "Generate Meal Plan",
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void showGenBottomSheet(
    BuildContext context,
    MealPlanProvider provider,
    String response,
  ) {
    final genProvider = Provider.of<GenerativeProvider>(context, listen: false);
    final prompt =
        """
Generate a meal plan:
- Calories: ${provider.calories.round()}
- Goal: ${provider.healthGoal}
- Restrictions: ${provider.restrictions.join(", ")}
- Cuisines: ${provider.cuisines.join(", ")}
- Meals per day: ${provider.mealPerDay}
""";
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      enableDrag: true,
      isScrollControlled: true,
      builder: (_) {
        return ChangeNotifierProvider.value(
          value: genProvider,
          child: Consumer<GenerativeProvider>(
            builder: (context, g, _) {
              return SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "Your AI Generated Meal Plan",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: g.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ListView(
                              padding: const EdgeInsets.all(16),
                              children: [
                                CustomText(
                                  text:
                                      "Calories: ${provider.calories.round()}",
                                  fontWeight: FontWeight.w700,
                                ),
                                CustomText(
                                  text:
                                      "Restrictions: ${provider.restrictions.join(", ")}",
                                  fontWeight: FontWeight.w700,
                                ),
                                CustomText(
                                  text: "Goal: ${provider.healthGoal}",
                                  fontWeight: FontWeight.w700,
                                ),
                                CustomText(
                                  text:
                                      "Cuisines: ${provider.cuisines.join(", ")}",
                                  fontWeight: FontWeight.w700,
                                ),
                                CustomText(
                                  text:
                                      "Meal types: ${provider.mealTypes.join(", ")}",
                                  fontWeight: FontWeight.w700,
                                ),
                                CustomText(
                                  text: "Meals per day: ${provider.mealPerDay}",
                                  fontWeight: FontWeight.w700,
                                ),
                                const SizedBox(height: 20),
                                if (g.responseText != null)
                                  Text(g.responseText!)
                                else
                                  const CustomText(text: "no ai res"),
                              ],
                            ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      genProvider.generatePlanFood(
        prompt: "$prompt\n\n$response $prompt\n\n${mealDescCtrl.text}",
        images: [],
      );
    });
  }
}
