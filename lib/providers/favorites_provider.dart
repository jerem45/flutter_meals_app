import 'package:flutter_riverpod/legacy.dart';
import 'package:mealsapp/models/meals_model.dart';

class FavoriteMealNotifier extends StateNotifier<List<Meal>> {
  FavoriteMealNotifier() : super([]); //initialise la liste

  //methodes

  bool toggleMealFavoriteStatus(Meal data) {
    final mealIsFavorite = state.contains(data);

    if (mealIsFavorite) {
      state = state.where((m) => m.id != data.id).toList(); // pour le supprimer des favories
      return false;
    } else {
      state = [...state, data]; // pour l'ajouter aux favories
      return true;
    }
  }
}

//

final favoriteMealsProvider = StateNotifierProvider<FavoriteMealNotifier, List<Meal>>((ref) {
  return FavoriteMealNotifier();
});
