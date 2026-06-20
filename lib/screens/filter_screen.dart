import 'package:flutter/material.dart';

enum Filters { isGlutenFree, isLactoseFree, isVegetarian, isVegan }

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key, required this.selectedFilters});

  final Map<Filters, bool> selectedFilters;

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  var isGlutenFree = false;
  var isVegan = false;
  var isVegetarian = false;
  var isLactoseFree = false;

  @override
  void initState() {
    super.initState();
    isGlutenFree = widget.selectedFilters[Filters.isGlutenFree]!;
    isLactoseFree = widget.selectedFilters[Filters.isLactoseFree]!;
    isVegetarian = widget.selectedFilters[Filters.isVegetarian]!;
    isVegan = widget.selectedFilters[Filters.isVegan]!;
  }

  // PopScope(
  // canPop: false, // 1. Prevent the system from automatically popping the route
  // onPopInvokedWithResult: (didPop, result) {
  // // 2. If the route was already popped (e.g., via another trigger), do nothing
  // if (didPop) return;
  //
  // // 3. Manually pop the navigator with your filter payload
  // Navigator.pop(context, {
  // Filters.isGlutenFree: isGlutenFree,
  // Filters.isLactoseFree: isLactoseFree,
  // Filters.isVegetarian: isVegetarian,
  // Filters.isVegan: isVegan,
  // });
  // },
  //

  @override
  Widget build(BuildContext context) {
    // WillPopScope(
    //   onWillPop: () async {
    //     Navigator.pop(context, {
    //       Filters.isGlutenFree: isGlutenFree,
    //       Filters.isLactoseFree: isLactoseFree,
    //       Filters.isVegetarian: isVegetarian,
    //       Filters.isVegan: isVegan,
    //     });
    //     return false;
    //   },

    return Scaffold(
      appBar: AppBar(title: const Text('Your Filters')),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return; // triggered from somewhere else
          //below is our manual pop mechanism
          Navigator.pop(context, {
            Filters.isGlutenFree: isGlutenFree,
            Filters.isLactoseFree: isLactoseFree,
            Filters.isVegetarian: isVegetarian,
            Filters.isVegan: isVegan,
          });
        },
        child: Column(
          children: [
            switchListTile(
              title: 'Gluten Free',
              subTitle: 'Only includes gluten-free meals.',
              value: isGlutenFree,
              onTap: (checked) => setState(() {
                isGlutenFree = checked;
              }),
            ),
            switchListTile(
              title: 'Lactose Free',
              subTitle: 'Only includes lactose-free meals.',
              value: isLactoseFree,
              onTap: (checked) => setState(() {
                isLactoseFree = checked;
              }),
            ),
            switchListTile(
              title: 'Vegetarian',
              subTitle: 'Only includes vegetarian meals.',
              value: isVegetarian,
              onTap: (checked) => setState(() {
                isVegetarian = checked;
              }),
            ),
            switchListTile(
              title: 'Vegan',
              subTitle: 'Only includes vegan meals.',
              value: isVegan,
              onTap: (checked) => setState(() {
                isVegan = checked;
              }),
            ),
          ],
        ),
      ),
    );
  }

  SwitchListTile switchListTile({
    required String title,
    required String subTitle,
    required bool value,
    required void Function(bool) onTap,
  }) {
    final theme = Theme.of(context);

    return SwitchListTile(
      title: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
      subtitle: Text(
        subTitle,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
      value: value,
      onChanged: onTap,
    );
  }
}
