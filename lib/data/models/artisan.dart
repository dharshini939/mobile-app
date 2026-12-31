import 'package:flutter/material.dart';

/// Represents a master weaver or handloom studio artisan on Weavora.
class Artisan {
  const Artisan({
    required this.id,
    required this.name,
    required this.cluster,
    required this.location,
    required this.craftSpecialty,
    required this.bio,
    required this.yearsExperience,
    required this.activeLooms,
    required this.rating,
    required this.verifiedCluster,
    required this.signaturePalette,
  });

  final String id;
  final String name;
  final String cluster;
  final String location;
  final String craftSpecialty;
  final String bio;
  final int yearsExperience;
  final int activeLooms;
  final double rating;
  final bool verifiedCluster;
  final List<Color> signaturePalette;
}
