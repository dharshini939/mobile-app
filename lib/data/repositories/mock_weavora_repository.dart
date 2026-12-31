import '../../core/theme/app_colors.dart';
import '../models/artisan.dart';
import '../models/textile_product.dart';
import '../models/weave_pattern.dart';

/// Seed data repository for Phase 1 project verification and scaffolding.
class MockWeavoraRepository {
  const MockWeavoraRepository();

  List<TextileProduct> getProducts() => const <TextileProduct>[
        TextileProduct(
          id: 'prd-01',
          title: 'Kanchipuram Zari Border Silk',
          category: 'Handloom Sarees',
          artisanName: 'Meenakshi Loom Collective',
          originRegion: 'Kanchipuram, Tamil Nadu',
          fabricMaterial: 'Pure Mulberry Silk',
          priceInr: 14800,
          loomHours: 72,
          isFeatured: true,
        ),
        TextileProduct(
          id: 'prd-02',
          title: 'Pochampally Double Ikat Stole',
          category: 'Ikat & Patola',
          artisanName: 'Raghavendra Weavers',
          originRegion: 'Pochampally, Telangana',
          fabricMaterial: 'Mercerized Cotton',
          priceInr: 3450,
          loomHours: 28,
          isFeatured: true,
        ),
        TextileProduct(
          id: 'prd-03',
          title: 'Unbleached Organic Khadi Tunic',
          category: 'Khadi & Linen',
          artisanName: 'Sabarmati Craft Guild',
          originRegion: 'Ahmedabad, Gujarat',
          fabricMaterial: 'Handspun Organic Khadi',
          priceInr: 2650,
          loomHours: 16,
          isFeatured: false,
        ),
      ];

  List<Artisan> getArtisans() => const <Artisan>[
        Artisan(
          id: 'art-01',
          name: 'Meenakshi Loom Collective',
          cluster: 'Kanchipuram Cluster',
          craftSpecialty: 'Korvai & Petni Silk Weaving',
          yearsExperience: 24,
          rating: 4.9,
          verifiedCluster: true,
        ),
        Artisan(
          id: 'art-02',
          name: 'Raghavendra Weavers',
          cluster: 'Bhoodan Pochampally',
          craftSpecialty: 'Geometric Double Ikat',
          yearsExperience: 18,
          rating: 4.8,
          verifiedCluster: true,
        ),
        Artisan(
          id: 'art-03',
          name: 'Kullu Heritage Guild',
          cluster: 'Kullu Valley, Himachal',
          craftSpecialty: 'Pashmina & Wool Shawls',
          yearsExperience: 30,
          rating: 4.9,
          verifiedCluster: true,
        ),
      ];

  List<WeavePattern> getPatterns() => const <WeavePattern>[
        WeavePattern(
          id: 'pat-01',
          name: 'Terracotta Heritage Twill',
          structure: 'Twill Weave',
          warpCount: 120,
          weftCount: 96,
          palette: [
            AppColors.terracotta,
            AppColors.rawLinen,
            AppColors.deepIndigo,
          ],
        ),
        WeavePattern(
          id: 'pat-02',
          name: 'Indigo Saffron Checks',
          structure: 'Plain Weave',
          warpCount: 84,
          weftCount: 84,
          palette: [
            AppColors.deepIndigo,
            AppColors.saffronGold,
            AppColors.warmIvory,
          ],
        ),
      ];
}
