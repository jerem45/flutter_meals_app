import 'package:flutter/material.dart';
import 'package:mealsapp/screens/category_screen.dart';
import 'package:mealsapp/screens/filter_screen.dart';
import 'package:mealsapp/screens/main_drawer.dart';
import 'package:mealsapp/screens/meals_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/providers/favorites_provider.dart';
import 'package:mealsapp/providers/filter_provider.dart';

class Tabs extends ConsumerStatefulWidget {
  const Tabs({super.key});
  @override
  ConsumerState<Tabs> createState() {
    return _Tabs();
  }
}

class _Tabs extends ConsumerState<Tabs> {
  int _pageIndex = 0;

  void _displayPage(int index) {
    setState(() {
      _pageIndex = index;
    });
  }

  void _activeDrawerScreens(String id) async {
    if (id == 'filter') {
      await Navigator.of(
        context,
      ).push<Map<Filters, bool>>(MaterialPageRoute(builder: (ctx) => const FilterScreen()));
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    String activePageTitle = 'Selectionner la catégorie';
    final availableDataMeals = ref.watch(filterMealsProvider);

    Widget defaultPage = CategoryScreen(availableMeal: availableDataMeals);
    if (_pageIndex == 1) {
      final favoriteMealsProv = ref.watch(favoriteMealsProvider);
      defaultPage = MealsScreen(meals: favoriteMealsProv);
      activePageTitle = "Vos favories";
    }

    return Scaffold(
      appBar: AppBar(title: Text(activePageTitle)),
      drawer: MainDrawer(screenId: _activeDrawerScreens),
      bottomNavigationBar: BottomNavigationBar(
        onTap: _displayPage,
        currentIndex: _pageIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label: 'Catégories'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Vos favories'),
        ],
      ),
      body: defaultPage,
    );
  }
}
