import 'package:flutter/material.dart';
import 'package:meals/model/meal_model.dart';
import 'package:meals/screens/categories_screen.dart';
import 'package:meals/screens/meals_screen.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  var _selectedTabInd = 0;
  final List<MealModel> _favouriteMeals = [];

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

    messenger.showSnackBar(SnackBar(content: Text(message), showCloseIcon: true,));
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen = CategoriesScreen(onToggleMeal: _toggleFavouriteMeal);
    if (_selectedTabInd == 1) {
      activeScreen = MealsScreen(
        onToggleMeal: _toggleFavouriteMeal,
        meals: _favouriteMeals,
      );
    }

    var title = _selectedTabInd == 0 ? 'Pick your category' : 'Your favourites';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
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
