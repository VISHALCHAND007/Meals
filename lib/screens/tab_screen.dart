import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/providers/favourite_provider.dart';
import 'package:meals/providers/filters_provider.dart';
import 'package:meals/screens/categories_screen.dart';
import 'package:meals/screens/filter_screen.dart';
import 'package:meals/screens/meals_screen.dart';
import 'package:meals/widgets/custom_drawer.dart';



class TabScreen extends ConsumerStatefulWidget {
  const TabScreen({super.key});

  @override
  ConsumerState<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends ConsumerState<TabScreen> {
  var _selectedTabInd = 0;

  void _setDrawerScreen(String identifier) async {
    Navigator.pop(context);
    if (identifier == 'filters') {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const FilterScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final favouriteMeals = ref.watch(favouriteMealsProvider);
    final availableMeals = ref.watch(filteredMealsProvider);

    Widget activeScreen = CategoriesScreen(
      meals: availableMeals,
    );
    if (_selectedTabInd == 1) {
      activeScreen = MealsScreen(
        meals: favouriteMeals,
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
