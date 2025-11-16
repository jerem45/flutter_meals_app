import 'package:flutter/material.dart';
import 'package:mealsapp/widgets/meals_item_trait.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:mealsapp/models/meals_model.dart';

class MealsItems extends StatelessWidget {
  const MealsItems({super.key, required this.meal, required this.selectedMeal});
  final Meal meal;
  final void Function(BuildContext context, Meal meal) selectedMeal;

  String get displayComplexity {
    return meal.complexity.name[0].toUpperCase() + meal.complexity.name.substring(1);
  }

  String get displayaffordability {
    return meal.affordability.name[0].toUpperCase() + meal.affordability.name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.hardEdge, // pour forcer le radius si nn il ne se fait pas sur les card
      elevation: 3,
      child: InkWell(
        onTap: () {
          selectedMeal(context, meal);
        },
        child: Stack(
          children: [
            FadeInImage(
              placeholder: MemoryImage(kTransparentImage),
              image: NetworkImage(meal.imageUrl),
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                alignment: Alignment.center,
                color: Colors.black26,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      maxLines: 2,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      meal.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MealsItemTrait(label: '${meal.duration} min', traitIcon: Icons.schedule),
                        MealsItemTrait(label: displayComplexity, traitIcon: Icons.schedule),
                        MealsItemTrait(label: displayaffordability, traitIcon: Icons.schedule),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
