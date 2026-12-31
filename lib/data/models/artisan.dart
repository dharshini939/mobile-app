/// Represents a master weaver or handloom studio artisan on Weavora.
class Artisan {
  const Artisan({
    required this.id,
    required this.name,
    required this.cluster,
    required this.craftSpecialty,
    required this.yearsExperience,
    required this.rating,
    required this.verifiedCluster,
  });

  final String id;
  final String name;
  final String cluster;
  final String craftSpecialty;
  final int yearsExperience;
  final double rating;
  final bool verifiedCluster;
}
