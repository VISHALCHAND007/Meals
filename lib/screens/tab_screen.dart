import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/model/meal_model.dart';
import 'package:meals/screens/categories_screen.dart';
import 'package:meals/screens/filter_screen.dart';
import 'package:meals/screens/meals_screen.dart';
import 'package:meals/widgets/custom_drawer.dart';

final kDefaultFilters = {
  Filters.isLactoseFree: false,
  Filters.isGlutenFree: false,
  Filters.isVegan: false,
  Filters.isVegetarian: false,
};

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  var _selectedTabInd = 0;
  final List<MealModel> _favouriteMeals = [];
  Map<Filters, bool> _filters = kDefaultFilters;

  void _toggleFavouriteMeal(MealModel meal) {
    final isPresent = _favouriteMeals.contains(meal);
    var message = 'Meal marked as favourite';

    if (isPresent) {
      setState(() {
        _favouriteMeals.remove(meal);
      });
      message = 'Meal removed from favourite';
    } else {
      setState(() {
        _favouriteMeals.add(meal);
      });
    }
    _showSnackBar(message);
  }

  void _showSnackBar(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(content: Text(message), showCloseIcon: true),
    );
  }

  void _setDrawerScreen(String identifier) async {
    Navigator.pop(context);
    if (identifier == 'filters') {
      final filters = await Navigator.push<Map<Filters, bool>>(
        context,
        MaterialPageRoute(
          builder: (_) => FilterScreen(selectedFilters: _filters),
        ),
      );
      setState(() {
        _filters = filters ?? kDefaultFilters;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableMeals = dummyMeals.where((meal) {
      if (_filters[Filters.isVegan]! && !meal.isVegan) return false;

      if (_filters[Filters.isLactoseFree]! && !meal.isLactoseFree) return false;

      if (_filters[Filters.isGlutenFree]! && !meal.isGlutenFree) return false;

      if (_filters[Filters.isVegetarian]! && !meal.isVegetarian) return false;

      return true;
    }).toList();

    Widget activeScreen = CategoriesScreen(
      meals: availableMeals,
      onToggleMeal: _toggleFavouriteMeal,
    );
    if (_selectedTabInd == 1) {
      activeScreen = MealsScreen(
        onToggleMeal: _toggleFavouriteMeal,
        meals: _favouriteMeals,
      );
    }

    var title = _selectedTabInd == 0 ? 'Pick your category' : 'Your favourites';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      drawer: CustomDrawer(onTabSelected: _setDrawerScreen),
      body: activeScreen,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabInd,
        onTap: (ind) => setState(() {
          _selectedTabInd = ind;
        }),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Category',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favourite'),
        ],
      ),
    );
  }
}
