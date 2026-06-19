import 'package:flutter/material.dart';
import 'package:meals/model/category_model.dart';

class CategoryGridItem extends StatelessWidget {
  const CategoryGridItem({super.key, required this.categoryModel});

  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scafoldMessenger = ScaffoldMessenger.of(context);

    void showSnackBar() {
      scafoldMessenger.hideCurrentSnackBar();
      scafoldMessenger.showSnackBar(
        const SnackBar(
          content: Text('Tapped'),
          duration: Duration(seconds: 4),
          showCloseIcon: true,
        ),
      );
    }

    return InkWell(
      onTap: showSnackBar,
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
