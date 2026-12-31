import 'package:flutter/material.dart';

/// Represents a configurable weave structure blueprint in the Weave Studio.
class WeavePattern {
  const WeavePattern({
    required this.id,
    required this.name,
    required this.structure,
    required this.warpCount,
    required this.weftCount,
    required this.palette,
  });

  final String id;
  final String name;
  final String structure;
  final int warpCount;
  final int weftCount;
  final List<Color> palette;
}
