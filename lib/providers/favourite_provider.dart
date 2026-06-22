import 'package:flutter_riverpod/legacy.dart';
import 'package:meals/model/meal_model.dart';

class FavouriteNotifier extends StateNotifier<List<MealModel>> {
  FavouriteNotifier() : super([]);

  bool toggleFavouriteMeal(MealModel meal) {
    final isFavourite = state.contains(meal);
    if (isFavourite) {
      //remove
      state = state.where((m) => m.id != meal.id).toList();
    } else {
      //add
      state = [...state, meal];
    }
    return !isFavourite;
  }
}

final favouriteMealsProvider =
    StateNotifierProvider<FavouriteNotifier, List<MealModel>>((ref) {
      return FavouriteNotifier();
    });
