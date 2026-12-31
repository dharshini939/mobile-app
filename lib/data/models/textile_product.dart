/// Represents a handloom textile or artisan fashion item in the catalog.
class TextileProduct {
  const TextileProduct({
    required this.id,
    required this.title,
    required this.category,
    required this.artisanName,
    required this.originRegion,
    required this.fabricMaterial,
    required this.priceInr,
    required this.loomHours,
    required this.isFeatured,
  });

  final String id;
  final String title;
  final String category;
  final String artisanName;
  final String originRegion;
  final String fabricMaterial;
  final double priceInr;
  final int loomHours;
  final bool isFeatured;
}
