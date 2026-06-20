import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/widgets/category_grid_item.dart';

import '../model/meal_model.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key, required this.onToggleMeal});

  final void Function(MealModel meal) onToggleMeal;

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const .all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
      ),
      children: dummyCategories
          .map(
            (category) => CategoryGridItem(
              categoryModel: category,
              onToggleMeal: onToggleMeal,
            ),
          )
          .toList(),
    );
  }
}
