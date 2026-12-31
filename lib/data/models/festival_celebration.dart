import 'package:flutter/material.dart';

/// Represents a traditional Indian festival or handloom community celebration.
class FestivalCelebration {
  const FestivalCelebration({
    required this.id,
    required this.name,
    required this.state,
    required this.monthSeason,
    required this.celebrationType,
    required this.textileHighlight,
    required this.description,
    required this.palette,
  });

  final String id;
  final String name;
  final String state;
  final String monthSeason;
  final String celebrationType;
  final String textileHighlight;
  final String description;
  final List<Color> palette;
}
