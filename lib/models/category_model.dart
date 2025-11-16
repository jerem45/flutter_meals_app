import 'package:flutter/material.dart';

class CategoryModel {
  const CategoryModel({required this.id, required this.title, this.ctgColor = Colors.deepOrange});
  final String id;
  final String title;
  final Color ctgColor;
}
