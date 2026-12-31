import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models/artisan.dart';
import '../models/heritage_tradition.dart';
import '../models/textile_product.dart';
import '../models/weave_pattern.dart';

/// Curated seed repository powering Weavora marketplace, artisans, and studio.
class MockWeavoraRepository {
  const MockWeavoraRepository();

  List<TextileProduct> getProducts() => const <TextileProduct>[
        TextileProduct(
          id: 'prd-01',
          title: 'Kanchipuram Zari Silk',
          subtitle: 'Temple border korvai weave in pure mulberry silk',
          category: 'Handloom Sarees',
          artisanName: 'Meenakshi Loom Collective',
          originRegion: 'Kanchipuram, Tamil Nadu',
          fabricMaterial: 'Pure Mulberry Silk & Zari',
          weaveStructure: 'Jacquard Motif',
          story:
              'Handwoven using the traditional three-shuttle korvai technique, interlocking vibrant temple borders with luminous silk.',
          priceInr: 14800,
          loomHours: 72,
          rating: 4.9,
          isFeatured: true,
          palette: [
            AppColors.terracotta,
            AppColors.saffronGold,
            AppColors.deepIndigo,
          ],
        ),
        TextileProduct(
          id: 'prd-02',
          title: 'Pochampally Double Ikat',
          subtitle: 'Resist-dyed geometric diamond motifs in cotton',
          category: 'Ikat & Patola',
          artisanName: 'Raghavendra Weavers',
          originRegion: 'Pochampally, Telangana',
          fabricMaterial: 'Combed Mercerized Cotton',
          weaveStructure: 'Double Ikat',
          story:
              'Both warp and weft yarns are tie-dyed before weaving so intricate geometric patterns align crisply on the pit loom.',
          priceInr: 3450,
          loomHours: 28,
          rating: 4.8,
          isFeatured: true,
          palette: [
            AppColors.deepIndigo,
            AppColors.rawLinen,
            AppColors.terracotta,
          ],
        ),
        TextileProduct(
          id: 'prd-03',
          title: 'Kullu Heritage Wool Shawl',
          subtitle: 'Hand-spun kinnauri motifs along natural wool border',
          category: 'Artisan Shawls',
          artisanName: 'Kullu Heritage Guild',
          originRegion: 'Kullu Valley, Himachal',
          fabricMaterial: '100% Himalayan Sheep Wool',
          weaveStructure: 'Twill Weave',
          story:
              'Woven on wooden frame looms in the Himalayan foothills with symbolic geometric borders colored by natural mineral dyes.',
          priceInr: 5200,
          loomHours: 40,
          rating: 4.9,
          isFeatured: true,
          palette: [
            AppColors.roseMadder,
            AppColors.saffronGold,
            AppColors.loomCharcoal,
          ],
        ),
        TextileProduct(
          id: 'prd-04',
          title: 'Sabarmati Organic Khadi',
          subtitle: 'Breathable hand-spun unbleached tunic fabric',
          category: 'Khadi & Linen',
          artisanName: 'Sabarmati Craft Guild',
          originRegion: 'Ahmedabad, Gujarat',
          fabricMaterial: 'Handspun Organic Khadi',
          weaveStructure: 'Plain Weave',
          story:
              'Spun on traditional charkhas and woven on pit looms, creating an airy slub texture that softens with every wash.',
          priceInr: 2650,
          loomHours: 16,
          rating: 4.7,
          isFeatured: false,
          palette: [
            AppColors.rawLinen,
            AppColors.sageLeaf,
            AppColors.mutedTaupe,
          ],
        ),
        TextileProduct(
          id: 'prd-05',
          title: 'Chanderi Tissue Kurta',
          subtitle: 'Sheer silk-warp linen with delicate butti accents',
          category: 'Khadi & Linen',
          artisanName: 'Narmada Handloom House',
          originRegion: 'Chanderi, Madhya Pradesh',
          fabricMaterial: 'Silk Warp & Cotton Weft',
          weaveStructure: 'Plain Weave',
          story:
              'Known for weightless drape and fine transparency, every floral butti motif is hand-inserted with extra weft needles.',
          priceInr: 4100,
          loomHours: 34,
          rating: 4.8,
          isFeatured: false,
          palette: [
            AppColors.saffronGold,
            AppColors.warmIvory,
            AppColors.terracotta,
          ],
        ),
        TextileProduct(
          id: 'prd-06',
          title: 'Chettinad Indigo Table Runner',
          subtitle: 'Bold heirloom checks dyed with natural indigo',
          category: 'Home Textiles',
          artisanName: 'Karaikudi Loom Studio',
          originRegion: 'Karaikudi, Tamil Nadu',
          fabricMaterial: 'Coarse Handloom Cotton',
          weaveStructure: 'Twill Weave',
          story:
              'Crisp architectural stripes and checks rooted in Chettinad heritage, finished with hand-knotted tassels.',
          priceInr: 1850,
          loomHours: 12,
          rating: 4.7,
          isFeatured: false,
          palette: [
            AppColors.deepIndigo,
            AppColors.sageLeaf,
            AppColors.wovenSand,
          ],
        ),
      ];

  List<Artisan> getArtisans() => const <Artisan>[
        Artisan(
          id: 'art-01',
          name: 'Meenakshi Loom Collective',
          cluster: 'Kanchipuram Cluster',
          location: 'Tamil Nadu',
          craftSpecialty: 'Korvai & Petni Silk Weaving',
          bio:
              'A 28-family weaving collective preserving heirloom three-shuttle silk joins and authentic temple motifs.',
          yearsExperience: 24,
          activeLooms: 18,
          rating: 4.9,
          verifiedCluster: true,
          signaturePalette: [
            AppColors.terracotta,
            AppColors.saffronGold,
            AppColors.deepIndigo,
          ],
        ),
        Artisan(
          id: 'art-02',
          name: 'Raghavendra Weavers',
          cluster: 'Bhoodan Pochampally',
          location: 'Telangana',
          craftSpecialty: 'Geometric Double Ikat',
          bio:
              'Master dyers and pit-loom artisans specializing in precision resist-dyed telia rumal and double ikat textiles.',
          yearsExperience: 18,
          activeLooms: 14,
          rating: 4.8,
          verifiedCluster: true,
          signaturePalette: [
            AppColors.deepIndigo,
            AppColors.rawLinen,
            AppColors.roseMadder,
          ],
        ),
        Artisan(
          id: 'art-03',
          name: 'Kullu Heritage Guild',
          cluster: 'Kullu Valley Guild',
          location: 'Himachal Pradesh',
          craftSpecialty: 'Pashmina & Kinnauri Shawls',
          bio:
              'Women-led mountain guild crafting warm hand-carded wool shawls with vibrant geometric border patterns.',
          yearsExperience: 30,
          activeLooms: 22,
          rating: 4.9,
          verifiedCluster: true,
          signaturePalette: [
            AppColors.roseMadder,
            AppColors.saffronGold,
            AppColors.loomCharcoal,
          ],
        ),
        Artisan(
          id: 'art-04',
          name: 'Sabarmati Craft Guild',
          cluster: 'Sabarmati Khadi Cluster',
          location: 'Gujarat',
          craftSpecialty: 'Zero-Carbon Organic Khadi',
          bio:
              'Producing breathable handspun cotton and natural indigo textiles powered entirely by manual charkhas and pit looms.',
          yearsExperience: 21,
          activeLooms: 16,
          rating: 4.7,
          verifiedCluster: true,
          signaturePalette: [
            AppColors.sageLeaf,
            AppColors.rawLinen,
            AppColors.mutedTaupe,
          ],
        ),
      ];

  List<WeavePattern> getPatterns() => const <WeavePattern>[
        WeavePattern(
          id: 'pat-01',
          name: 'Terracotta Heritage Twill',
          structure: 'Twill Weave',
          description: 'Diagonal rib weave balancing durability and drape.',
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
          description: 'Balanced 1:1 over-under grid with saffron accent picks.',
          warpCount: 84,
          weftCount: 84,
          palette: [
            AppColors.deepIndigo,
            AppColors.saffronGold,
            AppColors.warmIvory,
          ],
        ),
        WeavePattern(
          id: 'pat-03',
          name: 'Pochampally Diamond Ikat',
          structure: 'Double Ikat',
          description: 'Stepped geometric diamond motifs in warp & weft resist.',
          warpCount: 108,
          weftCount: 108,
          palette: [
            AppColors.roseMadder,
            AppColors.wovenSand,
            AppColors.deepIndigo,
          ],
        ),
        WeavePattern(
          id: 'pat-04',
          name: 'Kanchipuram Temple Border',
          structure: 'Jacquard Motif',
          description: 'Stepped temple spire motif woven in rich zari tones.',
          warpCount: 140,
          weftCount: 112,
          palette: [
            AppColors.saffronGold,
            AppColors.terracotta,
            AppColors.midnightIndigo,
          ],
        ),
      ];

  List<List<Color>> getStudioPalettes() => const <List<Color>>[
        [AppColors.terracotta, AppColors.rawLinen, AppColors.deepIndigo],
        [AppColors.deepIndigo, AppColors.saffronGold, AppColors.warmIvory],
        [AppColors.sageLeaf, AppColors.wovenSand, AppColors.loomCharcoal],
        [AppColors.roseMadder, AppColors.saffronGold, AppColors.deepIndigo],
      ];

  List<HeritageTradition> getHeritageTraditions() => const <HeritageTradition>[
        HeritageTradition(
          id: 'her-01',
          title: 'Kanchipuram Korvai Silk',
          region: 'Kanchipuram',
          state: 'Tamil Nadu',
          era: 'Chola & Vijayanagara Heritage (400+ yrs)',
          craftTechnique:
              'Three-shuttle interlocking weave joining contrasting temple borders to pure mulberry silk.',
          culturalSignificance:
              'Celebrated across South Indian weddings and temple festivals, featuring motifs inspired by Pallava architecture and peacock plumage.',
          weaveStructure: 'Jacquard Motif',
          giTagged: true,
          palette: [
            AppColors.terracotta,
            AppColors.saffronGold,
            AppColors.deepIndigo,
          ],
        ),
        HeritageTradition(
          id: 'her-02',
          title: 'Pochampally Double Ikat',
          region: 'Bhoodan Pochampally',
          state: 'Telangana',
          era: '19th Century Telia Rumal Lineage',
          craftTechnique:
              'Precision tie-dyeing of both warp and weft yarns prior to pit-loom weaving.',
          culturalSignificance:
              'Recognized globally for mathematical geometric symmetry and natural oil-treated cotton dyeing traditions.',
          weaveStructure: 'Double Ikat',
          giTagged: true,
          palette: [
            AppColors.deepIndigo,
            AppColors.rawLinen,
            AppColors.roseMadder,
          ],
        ),
        HeritageTradition(
          id: 'her-03',
          title: 'Banarasi Kadwa Brocade',
          region: 'Varanasi',
          state: 'Uttar Pradesh',
          era: 'Mughal & Ganga-Jamuni Craft Era',
          craftTechnique:
              'Extra-weft brocade weaving using gold and silver zari threads without floating yarns on the reverse.',
          culturalSignificance:
              'An emblem of Indian ceremonial textiles, blending floral jaal, paisley (kalga), and sacred river motifs.',
          weaveStructure: 'Jacquard Motif',
          giTagged: true,
          palette: [
            AppColors.roseMadder,
            AppColors.saffronGold,
            AppColors.midnightIndigo,
          ],
        ),
        HeritageTradition(
          id: 'her-04',
          title: 'Kullu Kinnauri Shawls',
          region: 'Kullu Valley',
          state: 'Himachal Pradesh',
          era: 'Himalayan Pastoral Tradition',
          craftTechnique:
              'Hand-carded sheep and pashmina wool woven on wooden frame looms with vibrant geometric bands.',
          culturalSignificance:
              'Symbolizes mountain hospitality and seasonal festivals, using motifs representing peaks, rivers, and folklores.',
          weaveStructure: 'Twill Weave',
          giTagged: true,
          palette: [
            AppColors.sageLeaf,
            AppColors.saffronGold,
            AppColors.loomCharcoal,
          ],
        ),
      ];
}
