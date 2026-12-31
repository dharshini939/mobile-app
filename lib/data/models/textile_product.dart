import 'package:flutter/material.dart';

/// Represents a handloom textile or artisan fashion item in the catalog.
class TextileProduct {
  const TextileProduct({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.artisanName,
    required this.originRegion,
    required this.fabricMaterial,
    required this.weaveStructure,
    required this.story,
    required this.priceInr,
    required this.loomHours,
    required this.rating,
    required this.isFeatured,
    required this.palette,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String artisanName;
  final String originRegion;
  final String fabricMaterial;
  final String weaveStructure;
  final String story;
  final double priceInr;
  final int loomHours;
  final double rating;
  final bool isFeatured;
  final List<Color> palette;
}
