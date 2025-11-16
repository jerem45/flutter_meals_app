import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/models/meals_model.dart';
import 'package:mealsapp/providers/favorites_provider.dart';

class MealDetailScreen extends ConsumerWidget {
  const MealDetailScreen({super.key, required this.meal});
  final Meal meal;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteMealsList = ref.watch(favoriteMealsProvider);
    final isFav = favoriteMealsList.contains(meal);
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              final wasAdded = ref
                  .read(favoriteMealsProvider.notifier)
                  .toggleMealFavoriteStatus(meal);
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(wasAdded ? 'ajouter aux Favoris' : 'Suprrimer des Favoris')),
              );
            },
            icon: isFav ? Icon(Icons.star) : Icon(Icons.star_border_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(meal.imageUrl),
            const SizedBox(height: 14),
            Text(
              "Ingrédients",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primaryContainer,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 14),
            ...meal.ingredients.map((data) {
              return Text(
                data,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.secondary),
              );
            }),
            SizedBox(height: 20),
            Text(
              "Etapes",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
            ),
            SizedBox(height: 14),
            ...meal.steps.map(
              (data) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  textAlign: TextAlign.center,
                  data,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.secondary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
