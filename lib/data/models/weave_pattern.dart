import 'package:flutter/material.dart';

/// Represents a configurable weave structure blueprint in the Weave Studio.
class WeavePattern {
  const WeavePattern({
    required this.id,
    required this.name,
    required this.structure,
    required this.description,
    required this.warpCount,
    required this.weftCount,
    required this.palette,
  });

  final String id;
  final String name;
  final String structure;
  final String description;
  final int warpCount;
  final int weftCount;
  final List<Color> palette;

  WeavePattern copyWith({
    String? name,
    String? structure,
    String? description,
    int? warpCount,
    int? weftCount,
    List<Color>? palette,
  }) {
    return WeavePattern(
      id: id,
      name: name ?? this.name,
      structure: structure ?? this.structure,
      description: description ?? this.description,
      warpCount: warpCount ?? this.warpCount,
      weftCount: weftCount ?? this.weftCount,
      palette: palette ?? this.palette,
    );
  }
}
