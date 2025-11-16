import 'package:flutter/material.dart';
import 'package:mealsapp/models/meals_model.dart';
import 'package:mealsapp/screens/meal_detail_screen.dart';
import 'package:mealsapp/widgets/meals_items.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key, this.title, required this.meals});
  final String? title;
  final List<Meal> meals;

  void selectMeal(BuildContext context, Meal meal) {
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => MealDetailScreen(meal: meal)));
  }

  @override
  Widget build(BuildContext context) {
    Widget mealcontent = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Oups...Il y a rien a afficher ici ! ",
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Selectionner une autres Catégories...",
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );

    if (meals.isEmpty) {
      mealcontent = mealcontent;
    }

    if (meals.isNotEmpty) {
      mealcontent = ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return MealsItems(meal: meals[index], selectedMeal: selectMeal);
        },
      );
    }
    if (title == null) {
      return mealcontent;
    }

    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: mealcontent,
    );
  }
}
