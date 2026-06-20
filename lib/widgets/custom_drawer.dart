import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key, required this.onTabSelected});

  final void Function(String) onTabSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.onPrimary,
                  theme.colorScheme.onPrimaryContainer.withAlpha(100),
                ],
                begin: .topLeft,
                end: .bottomRight,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood,
                  size: 44,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
                const SizedBox(width: 14),
                Text(
                  'Cooking up!',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
          drawerTile(
            theme,
            icon: Icons.restaurant,
            title: 'Meals',
            onTap: () => onTabSelected('meals'),
          ),
          drawerTile(
            theme,
            icon: Icons.settings,
            title: 'Filters',
            onTap: () => onTabSelected('filters'),
          ),
        ],
      ),
    );
  }

  ListTile drawerTile(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required Function() onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, size: 24),
      title: Text(
        title,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
