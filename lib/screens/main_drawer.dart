import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.screenId});
  final Function(String id) screenId;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.onSurface,
      elevation: 10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.onPrimary),
            padding: EdgeInsets.all(20),
            child: Center(
              child: ListTile(
                leading: Icon(
                  Icons.fastfood,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 38,
                ),
                title: Text(
                  "On Cuisine !",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ),
          ),
          ListTile(
            onTap: () => {screenId("meals")},
            leading: Icon(Icons.restaurant, color: Theme.of(context).colorScheme.primary, size: 30),
            title: Text(
              "Liste de Repas",
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.primary),
            ),
          ),
          ListTile(
            onTap: () => {screenId("filter")},
            leading: Icon(Icons.settings, color: Theme.of(context).colorScheme.primary, size: 30),
            title: Text(
              "Filtres & options",
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}
