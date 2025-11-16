import 'package:flutter/material.dart';
import 'package:mealsapp/data/category_data.dart';
import 'package:mealsapp/widgets/category_items.dart';
import 'package:mealsapp/screens/meals_screen.dart';
import 'package:mealsapp/models/category_model.dart';
import 'package:mealsapp/models/meals_model.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.availableMeal});

  final List<Meal> availableMeal;
  void ctgtNav(BuildContext context, CategoryModel categoryModel) {
    final filteredMeal = availableMeal
        .where((data) => data.categories.contains(categoryModel.id))
        .toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MealsScreen(title: categoryModel.title, meals: filteredMeal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView(
        padding: EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [
          ...availableCategories.map((data) {
            return CategoryItems(category: data, ctgtNavigation: () => ctgtNav(context, data));
          }),
        ],
      ),
    );
  }
}
