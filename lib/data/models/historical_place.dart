import 'package:flutter/material.dart';

/// Represents an important Indian historical place or heritage monument.
class HistoricalPlace {
  const HistoricalPlace({
    required this.id,
    required this.name,
    required this.city,
    required this.state,
    required this.era,
    required this.architectureStyle,
    required this.unescoSite,
    required this.description,
    required this.palette,
  });

  final String id;
  final String name;
  final String city;
  final String state;
  final String era;
  final String architectureStyle;
  final bool unescoSite;
  final String description;
  final List<Color> palette;
}
