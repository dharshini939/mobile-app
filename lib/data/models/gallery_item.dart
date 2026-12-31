import 'package:flutter/material.dart';

/// Represents a visual cultural heritage gallery card.
class GalleryItem {
  const GalleryItem({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.state,
    required this.weaveStructure,
    required this.caption,
    required this.palette,
  });

  final String id;
  final String title;
  final String category;
  final String location;
  final String state;
  final String weaveStructure;
  final String caption;
  final List<Color> palette;
}
