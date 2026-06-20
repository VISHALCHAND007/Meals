import 'package:flutter/material.dart';
import 'package:meals/model/meal_model.dart';
import 'package:meals/screens/meals_details_screen.dart';
import 'package:meals/widgets/meal_item_trait.dart';
import 'package:transparent_image/transparent_image.dart';

class MealItem extends StatelessWidget {
  const MealItem({super.key, required this.meal, required this.onToggleMeal});

  final MealModel meal;
  final void Function(MealModel meal) onToggleMeal;

  String get complexityText {
    return meal.complexity.name[0].toUpperCase() +
        meal.complexity.name.substring(1);
  }

  String get affordabilityText {
    return meal.affordability.name[0].toUpperCase() +
        meal.affordability.name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              MealsDetailsScreen(onToggleMeal: onToggleMeal, meal: meal),
        ),
      ),
      child: Card(
        margin: const .all(10),
        clipBehavior: .hardEdge,
        child: Stack(
          children: [
            Hero(
              tag: meal.id,
              child: FadeInImage(
                placeholder: MemoryImage(kTransparentImage),
                image: NetworkImage(meal.imageUrl),
                height: 200,
                width: .infinity,
                fit: .cover,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const .symmetric(vertical: 8, horizontal: 44),
                decoration: const BoxDecoration(color: Colors.black54),
                child: Column(
                  children: [
                    //title
                    Text(
                      meal.title,
                      textAlign: .center,
                      softWrap: true,
                      maxLines: 2,
                      overflow: .ellipsis,
                      //at the end the text will be clipped as -> ...
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: .bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    //other things in row
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        MealItemTrait(
                          label: '${meal.duration} min',
                          iconData: Icons.watch_later_outlined,
                        ),
                        const SizedBox(width: 12),
                        MealItemTrait(
                          label: complexityText,
                          iconData: Icons.work,
                        ),
                        const SizedBox(width: 12),
                        MealItemTrait(
                          label: affordabilityText,
                          iconData: Icons.attach_money_outlined,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
