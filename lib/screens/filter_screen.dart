import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/filters_provider.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(filtersProvider);
    final filtersNotifier = ref.watch(filtersProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Filters')),
      body: Column(
        children: [
          switchListTile(
            title: 'Gluten Free',
            subTitle: 'Only includes gluten-free meals.',
            value: filters[Filters.isGlutenFree]!,
            onTap: (checked) =>
                filtersNotifier.setFilter(Filters.isGlutenFree, checked),
            context: context,
          ),
          switchListTile(
            title: 'Lactose Free',
            subTitle: 'Only includes lactose-free meals.',
            value: filters[Filters.isLactoseFree]!,
            onTap: (checked) =>
                filtersNotifier.setFilter(Filters.isGlutenFree, checked),
            context: context,
          ),
          switchListTile(
            title: 'Vegetarian',
            subTitle: 'Only includes vegetarian meals.',
            value: filters[Filters.isVegetarian]!,
            onTap: (checked) =>
                filtersNotifier.setFilter(Filters.isVegetarian, checked),
            context: context,
          ),
          switchListTile(
            title: 'Vegan',
            subTitle: 'Only includes vegan meals.',
            value: filters[Filters.isVegan]!,
            onTap: (checked) =>
                filtersNotifier.setFilter(Filters.isVegan, checked),
            context: context,
          ),
        ],
      ),
    );
  }

  SwitchListTile switchListTile({
    required String title,
    required String subTitle,
    required bool value,
    required void Function(bool) onTap,
    required BuildContext context,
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
