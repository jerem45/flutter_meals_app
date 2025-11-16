import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/data/category_data.dart';

final mealsProvider = Provider((ref) {
  // Provider() est pratique que pour les liste statique
  return dummyMeals;
});
