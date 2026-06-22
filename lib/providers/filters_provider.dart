import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals/providers/meals_provider.dart';

final kDefaultFilters = {
  Filters.isLactoseFree: false,
  Filters.isGlutenFree: false,
  Filters.isVegan: false,
  Filters.isVegetarian: false,
};

enum Filters { isGlutenFree, isLactoseFree, isVegetarian, isVegan }

class FiltersNotifier extends StateNotifier<Map<Filters, bool>> {
  FiltersNotifier() : super(kDefaultFilters);

  void setFilters(Map<Filters, bool> selectedFilters) {
    state = selectedFilters;
  }

  void setFilter(Filters filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filtersProvider =
    StateNotifierProvider<FiltersNotifier, Map<Filters, bool>>((ref) {
      return FiltersNotifier();
    });

final filteredMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final filters = ref.watch(filtersProvider);

  return meals.where((meal) {
    if (filters[Filters.isVegan]! && !meal.isVegan) return false;

    if (filters[Filters.isLactoseFree]! && !meal.isLactoseFree) return false;

    if (filters[Filters.isGlutenFree]! && !meal.isGlutenFree) return false;

    if (filters[Filters.isVegetarian]! && !meal.isVegetarian) return false;

    return true;
  }).toList();
});
