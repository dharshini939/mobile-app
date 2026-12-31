import 'package:flutter/material.dart';

/// Represents an Indian cultural & handloom heritage tradition.
class HeritageTradition {
  const HeritageTradition({
    required this.id,
    required this.title,
    required this.region,
    required this.state,
    required this.era,
    required this.craftTechnique,
    required this.culturalSignificance,
    required this.weaveStructure,
    required this.giTagged,
    required this.palette,
  });

  final String id;
  final String title;
  final String region;
  final String state;
  final String era;
  final String craftTechnique;
  final String culturalSignificance;
  final String weaveStructure;
  final bool giTagged;
  final List<Color> palette;
}
