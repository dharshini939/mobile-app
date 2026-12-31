import 'package:flutter/material.dart';

/// Represents a regional Indian dish and its traditional recipe.
class TraditionalFood {
  const TraditionalFood({
    required this.id,
    required this.name,
    required this.region,
    required this.state,
    required this.mealType,
    required this.prepTime,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.palette,
  });

  final String id;
  final String name;
  final String region;
  final String state;
  final String mealType;
  final String prepTime;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final List<Color> palette;
}
