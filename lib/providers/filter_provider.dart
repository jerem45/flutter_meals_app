import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mealsapp/providers/meals_provider.dart';

enum Filters { glutenFree, lactoseFree, vegetarian, vegan }

class FilterNotifier extends StateNotifier<Map<Filters, bool>> {
  FilterNotifier()
    : super({
        Filters.glutenFree: false,
        Filters.lactoseFree: false,
        Filters.vegetarian: false,
        Filters.vegan: false,
      });
  setFilters(Map<Filters, bool> choosenFilter) {
    state = choosenFilter;
  }

  void setFilter(Filters filter, bool isActive) {
    state = {...state, filter: isActive}; // copy le map et les valeurs
  }
}

final filterProvider = StateNotifierProvider<FilterNotifier, Map<Filters, bool>>(
  (ref) => FilterNotifier(),
);

final filterMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilter = ref.watch(filterProvider);
  return meals.where((data) {
    if (activeFilter[Filters.glutenFree]! && !data.isGlutenFree) {
      return false;
    }

    if (activeFilter[Filters.lactoseFree]! && !data.isLactoseFree) {
      return false;
    }

    if (activeFilter[Filters.vegan]! && !data.isVegan) {
      return false;
    }

    if (activeFilter[Filters.vegetarian]! && !data.isVegetarian) {
      return false;
    }

    return true;
  }).toList();
});
