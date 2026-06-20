import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/model/category_model.dart';
import 'package:meals/screens/meals_screen.dart';

import '../model/meal_model.dart';

class CategoryGridItem extends StatelessWidget {
  const CategoryGridItem({
    super.key,
    required this.categoryModel,
    required this.onToggleMeal, required this.meals,
  });

  final CategoryModel categoryModel;
  final void Function(MealModel meal) onToggleMeal;
  final List<MealModel> meals;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final scafoldMessenger = ScaffoldMessenger.of(context);

    // void showSnackBar() {
    //   scafoldMessenger.hideCurrentSnackBar();
    //   scafoldMessenger.showSnackBar(
    //     SnackBar(
    //       content: Text(categoryModel.title),
    //       duration: const Duration(seconds: 4),
    //       showCloseIcon: true,
    //     ),
    //   );
    // }

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MealsScreen(
            title: categoryModel.title,
            onToggleMeal: onToggleMeal,
            meals: meals
                .where((meal) => meal.categories.contains(categoryModel.id))
                .toList(),
          ),
        ),
      ),
      splashColor: theme.primaryColor,
      borderRadius: .circular(16),
      child: Container(
        padding: const .all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [
              categoryModel.color.withAlpha(105),
              categoryModel.color.withAlpha(230),
            ],
            begin: .topLeft,
            end: .bottomRight,
          ),
        ),
        child: Text(
          categoryModel.title,
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
