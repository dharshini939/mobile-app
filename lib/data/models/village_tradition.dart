import 'package:flutter/material.dart';

/// Represents a traditional Indian village lifestyle practice or craft ritual.
class VillageTradition {
  const VillageTradition({
    required this.id,
    required this.title,
    required this.village,
    required this.state,
    required this.practiceType,
    required this.dailyRhythm,
    required this.description,
    required this.seasonality,
    required this.palette,
  });

  final String id;
  final String title;
  final String village;
  final String state;
  final String practiceType;
  final String dailyRhythm;
  final String description;
  final String seasonality;
  final List<Color> palette;
}
