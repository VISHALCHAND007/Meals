import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

import '../model/meal_model.dart';

class MealsDetailsScreen extends StatelessWidget {
  const MealsDetailsScreen({super.key, required this.meal});

  final MealModel meal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.star_outline)),
        ],
      ),
      body: Column(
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
        ],
      ),
    );
  }
}
