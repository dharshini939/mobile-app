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

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'structure': structure,
        'description': description,
        'warpCount': warpCount,
        'weftCount': weftCount,
        // ignore: deprecated_member_use
        'palette': palette.map((c) => c.value).toList(),
      };

  factory WeavePattern.fromJson(Map<String, dynamic> json) {
    final rawPalette = (json['palette'] as List<dynamic>? ?? const <dynamic>[])
        .map((value) => Color((value as num).toInt()))
        .toList();
    return WeavePattern(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      structure: json['structure'] as String? ?? 'Plain Weave',
      description: json['description'] as String? ?? '',
      warpCount: (json['warpCount'] as num?)?.toInt() ?? 80,
      weftCount: (json['weftCount'] as num?)?.toInt() ?? 80,
      palette: rawPalette,
    );
  }
}
