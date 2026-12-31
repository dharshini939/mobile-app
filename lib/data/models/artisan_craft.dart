import 'package:flutter/material.dart';

/// Represents a traditional Indian art form, pottery style, or handicraft.
class ArtisanCraft {
  const ArtisanCraft({
    required this.id,
    required this.name,
    required this.craftType,
    required this.region,
    required this.state,
    required this.material,
    required this.technique,
    required this.description,
    required this.palette,
  });

  final String id;
  final String name;
  final String craftType;
  final String region;
  final String state;
  final String material;
  final String technique;
  final String description;
  final List<Color> palette;
}
