import 'package:flutter/material.dart';

class FoodCategory {
  final String id;
  final String name;
  final String emoji;
  final Color color;
  final Color lightColor;

  const FoodCategory({
    required this.id,
    required this.name,
    required this.emoji,
    required this.color,
    required this.lightColor,
  });
}
