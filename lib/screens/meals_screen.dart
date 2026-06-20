import 'package:flutter/material.dart';
import 'package:meals/model/meal_model.dart';
import 'package:meals/widgets/meal_item.dart';
import 'package:meals/widgets/no_meal_found.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    this.title,
    required this.meals,
    required this.onToggleMeal,
  });

  final String? title;
  final List<MealModel> meals;
  final void Function(MealModel meal) onToggleMeal;

  @override
  Widget build(BuildContext context) {
    if (title == null) {
      return meals.isEmpty
          ? const NoMealFound()
          : ListView.builder(
              itemCount: meals.length,
              itemBuilder: (ctx, ind) =>
                  MealItem(meal: meals[ind], onToggleMeal: onToggleMeal),
            );
    }

    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: meals.isEmpty
          ? const NoMealFound()
          : ListView.builder(
              itemCount: meals.length,
              itemBuilder: (ctx, ind) =>
                  MealItem(meal: meals[ind], onToggleMeal: onToggleMeal),
            ),
    );
  }
}
