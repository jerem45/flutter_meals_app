import 'package:flutter/material.dart';
import 'package:mealsapp/models/category_model.dart';

class CategoryItems extends StatelessWidget {
  const CategoryItems({super.key, required this.category, required this.ctgtNavigation});
  final CategoryModel category;
  final Function() ctgtNavigation;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      splashColor: Theme.of(context).colorScheme.onPrimary,
      onTap: ctgtNavigation,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              category.ctgColor.withValues(alpha: 0.5),
              category.ctgColor.withValues(alpha: 0.9),
            ],
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomLeft,
          ),
        ),
        child: Text(
          category.title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.onPrimaryContainer),
        ),
      ),
    );
  }
}
