import 'package:flutter/material.dart';
import 'package:mealsapp/widgets/filters_options.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/providers/filter_provider.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilter = ref.watch(filterProvider);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Filtres")),
      body: Column(
        children: [
          FiltersOptions(
            defaultValueOption: activeFilter[Filters.glutenFree]!,
            onChangedOption: (_, newValue) {
              ref.read(filterProvider.notifier).setFilter(Filters.glutenFree, newValue);
            },
            title: "sans gluten",
            subtitle: "Affiche uniquement les repas sans gluten",
          ),
          FiltersOptions(
            defaultValueOption: activeFilter[Filters.lactoseFree]!,
            onChangedOption: (_, newValue) {
              ref.read(filterProvider.notifier).setFilter(Filters.lactoseFree, newValue);
            },
            title: "sans lactose",
            subtitle: "Affiche uniquement les repas sans lactose",
          ),
          FiltersOptions(
            defaultValueOption: activeFilter[Filters.vegan]!,
            onChangedOption: (_, newValue) {
              ref.read(filterProvider.notifier).setFilter(Filters.vegan, newValue);
            },
            title: "Végétarien",
            subtitle: "Affiche uniquement les repas végétarien",
          ),
          FiltersOptions(
            defaultValueOption: activeFilter[Filters.vegetarian]!,
            onChangedOption: (_, newValue) {
              ref.read(filterProvider.notifier).setFilter(Filters.vegetarian, newValue);
            },
            title: "Vegan",
            subtitle: "Affiche uniquement les repas vegan",
          ),
        ],
      ),
    );
  }
}
