import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/providers/favourite_provider.dart';
import 'package:transparent_image/transparent_image.dart';

import '../model/meal_model.dart';

class MealsDetailsScreen extends ConsumerWidget {
  const MealsDetailsScreen({super.key, required this.meal});

  final MealModel meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    void onToggleMeal() {
      final wasAdded = ref
          .read(favouriteMealsProvider.notifier)
          .toggleFavouriteMeal(meal);

      final scaffoldMessenger = ScaffoldMessenger.of(context);
      scaffoldMessenger.hideCurrentSnackBar();

      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(wasAdded ? 'Meal was added' : 'Meal was removed'),
          showCloseIcon: true,
          duration: const Duration(seconds: 5),
        ),
      );
    }

    final isFavourite = ref.watch(favouriteMealsProvider).contains(meal);

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(
            onPressed: onToggleMeal,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween<double>(begin: .9, end: 1).animate(animation),
                  child: child,
                );
              },
              child: Icon(
                key: ValueKey(isFavourite),
                isFavourite ? Icons.star : Icons.star_outline_outlined,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: meal.id,
              child: FadeInImage(
                placeholder: MemoryImage(kTransparentImage),
                image: NetworkImage(meal.imageUrl),
                height: 300,
                width: .infinity,
                fit: .cover,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Ingredients',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: .bold,
              ),
            ),
            const SizedBox(height: 14),
            for (final ingredient in meal.ingredients)
              Text(
                ingredient,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                  fontSize: 14,
                ),
              ),
            const SizedBox(height: 24),
            Text(
              'Steps',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: .bold,
              ),
            ),
            const SizedBox(height: 14),
            for (final step in meal.steps)
              Padding(
                padding: const .symmetric(vertical: 2, horizontal: 20),
                child: SizedBox(
                  width: .infinity,
                  child: Text(
                    '-> $step',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                      fontSize: 14,
                    ),
                    textAlign: .start,
                  ),
                ),
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
