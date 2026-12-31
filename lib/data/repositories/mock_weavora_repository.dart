import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models/artisan.dart';
import '../models/artisan_craft.dart';
import '../models/festival_celebration.dart';
import '../models/gallery_item.dart';
import '../models/heritage_tradition.dart';
import '../models/historical_place.dart';
import '../models/textile_product.dart';
import '../models/traditional_food.dart';
import '../models/village_tradition.dart';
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

  List<VillageTradition> getVillageTraditions() => const <VillageTradition>[
        VillageTradition(
          id: 'vil-01',
          title: 'Dawn Pit-Loom Courtyard Weaving',
          village: 'Koyyalagudem',
          state: 'Telangana',
          practiceType: 'Daily Craft Rhythm',
          dailyRhythm: '5:30 AM – 11:30 AM',
          description:
              'Families begin weaving at sunrise in cool earthen pit looms, where natural ground moisture keeps cotton warp threads supple without artificial sizing.',
          seasonality: 'Year-round (Peak in Winter)',
          palette: [
            AppColors.terracotta,
            AppColors.rawLinen,
            AppColors.deepIndigo,
          ],
        ),
        VillageTradition(
          id: 'vil-02',
          title: 'Fermented Natural Indigo Vatting',
          village: 'Bagru',
          state: 'Rajasthan',
          practiceType: 'Natural Dye Practice',
          dailyRhythm: 'Morning & Dusk Stirring',
          description:
              'Artisans tend sunken clay indigo vats using jaggery, lime, and cassia seeds, testing the living dye bath by aroma and coppery surface bloom.',
          seasonality: 'Post-Monsoon & Dry Months',
          palette: [
            AppColors.deepIndigo,
            AppColors.sageLeaf,
            AppColors.wovenSand,
          ],
        ),
        VillageTradition(
          id: 'vil-03',
          title: 'Street-Side Warp Sizing (Tana)',
          village: 'Chanderi',
          state: 'Madhya Pradesh',
          practiceType: 'Community Practice',
          dailyRhythm: '7:00 AM – 10:00 AM',
          description:
              'Neighbors stretch 20-meter silk and cotton warps along quiet village lanes, brushing rice-starch paste with hand-bound brushes.',
          seasonality: 'Clear Sunny Mornings',
          palette: [
            AppColors.saffronGold,
            AppColors.warmIvory,
            AppColors.terracotta,
          ],
        ),
        VillageTradition(
          id: 'vil-04',
          title: 'Harvest Loom Blessing & Pongal',
          village: 'Karaikudi',
          state: 'Tamil Nadu',
          practiceType: 'Seasonal Festival',
          dailyRhythm: 'Full-Day Village Gathering',
          description:
              'Weaving households decorate wooden looms with turmeric, sugarcane, and marigold garlands to honor raw cotton, sun, and craft.',
          seasonality: 'January Harvest',
          palette: [
            AppColors.saffronGold,
            AppColors.terracotta,
            AppColors.sageLeaf,
          ],
        ),
      ];

  List<FestivalCelebration> getFestivals() => const <FestivalCelebration>[
        FestivalCelebration(
          id: 'fes-01',
          name: 'Pongal & Loom Puja',
          state: 'Tamil Nadu',
          monthSeason: 'January • Harvest',
          celebrationType: 'Harvest & Craft Gratitude',
          textileHighlight: 'Kanchipuram Silk & Chettinad Cotton',
          description:
              'Four-day harvest celebration where families boil sweet pongal in clay pots, decorate looms with turmeric and sugarcane, and wear crisp new handloom sarees and dhotis.',
          palette: [
            AppColors.saffronGold,
            AppColors.terracotta,
            AppColors.sageLeaf,
          ],
        ),
        FestivalCelebration(
          id: 'fes-02',
          name: 'Bathukamma Floral Festival',
          state: 'Telangana',
          monthSeason: 'September–October • Autumn',
          celebrationType: 'Floral & Folk Celebration',
          textileHighlight: 'Pochampally Double Ikat & Gadwal',
          description:
              'Women stack concentric seasonal wildflowers into vibrant temple-like towers, singing folk songs in bright handwoven ikat and silk attire.',
          palette: [
            AppColors.roseMadder,
            AppColors.saffronGold,
            AppColors.deepIndigo,
          ],
        ),
        FestivalCelebration(
          id: 'fes-03',
          name: 'Kullu Dussehra Fair',
          state: 'Himachal Pradesh',
          monthSeason: 'October • Mountain Autumn',
          celebrationType: 'Valley Heritage Gathering',
          textileHighlight: 'Kullu Kinnauri Wool & Pashmina',
          description:
              'A week-long Himalayan gathering of village deities, folk music, and handloom bazaars showcasing brightly bordered woollen shawls.',
          palette: [
            AppColors.deepIndigo,
            AppColors.terracotta,
            AppColors.rawLinen,
          ],
        ),
        FestivalCelebration(
          id: 'fes-04',
          name: 'Dev Deepawali on the Ghats',
          state: 'Uttar Pradesh',
          monthSeason: 'November • Kartik Purnima',
          celebrationType: 'Festival of Lights',
          textileHighlight: 'Banarasi Kadwa Zari Brocade',
          description:
              'Millions of earthen diyas illuminate the Varanasi ghats while weaver quarters celebrate with classical music and ceremonial brocade.',
          palette: [
            AppColors.saffronGold,
            AppColors.midnightIndigo,
            AppColors.terracotta,
          ],
        ),
      ];

  List<TraditionalFood> getTraditionalFoods() => const <TraditionalFood>[
        TraditionalFood(
          id: 'food-01',
          name: 'Sakkarai Pongal',
          region: 'Kanchipuram',
          state: 'Tamil Nadu',
          mealType: 'Festive Sweet',
          prepTime: '35 mins',
          description:
              'Slow-simmered harvest rice and moong dal sweetened with palm jaggery, cardamom, and ghee-roasted cashews.',
          ingredients: [
            '1 cup raw rice & 1/3 cup yellow moong dal',
            '1.25 cups grated jaggery',
            '3 tbsp ghee, cashews & raisins',
            '1/2 tsp crushed green cardamom',
          ],
          steps: [
            'Dry-roast moong dal until fragrant and cook with rice until soft.',
            'Melt jaggery in warm water, strain, and simmer with the cooked rice-dal.',
            'Fold in cardamom and ghee-fried cashews and raisins.',
          ],
          palette: [
            AppColors.saffronGold,
            AppColors.terracotta,
            AppColors.rawLinen,
          ],
        ),
        TraditionalFood(
          id: 'food-02',
          name: 'Sarvapindi',
          region: 'Pochampally',
          state: 'Telangana',
          mealType: 'Savory Breakfast',
          prepTime: '25 mins',
          description:
              'Crisp rice-flour flatbread studded with soaked chana dal, peanuts, sesame seeds, and curry leaves, cooked in a cast-iron pan.',
          ingredients: [
            '2 cups rice flour',
            '1/4 cup soaked chana dal & roasted peanuts',
            '2 tbsp sesame seeds & cumin',
            'Chopped curry leaves, chili & salt',
          ],
          steps: [
            'Knead rice flour with spices, dal, peanuts, and warm water into a soft dough.',
            'Press evenly onto a greased heavy pan and poke small steam holes.',
            'Drizzle oil into the holes and roast covered until crisp golden.',
          ],
          palette: [
            AppColors.terracotta,
            AppColors.sageLeaf,
            AppColors.wovenSand,
          ],
        ),
        TraditionalFood(
          id: 'food-03',
          name: 'Siddu',
          region: 'Kullu Valley',
          state: 'Himachal Pradesh',
          mealType: 'Mountain Comfort',
          prepTime: '45 mins',
          description:
              'Steamed fermented wheat bread stuffed with spiced walnut and poppy-seed paste, served warm with clarified butter.',
          ingredients: [
            '2 cups whole wheat flour',
            '1/2 cup crushed walnuts & poppy seeds',
            'Green chili, coriander & cumin',
            'Pure mountain ghee for serving',
          ],
          steps: [
            'Rest yeasted wheat dough until airy and doubled.',
            'Fill dough rounds with spiced walnut-poppy paste and seal into crescents.',
            'Steam for 20 minutes and serve hot with melted ghee.',
          ],
          palette: [
            AppColors.sageLeaf,
            AppColors.rawLinen,
            AppColors.deepIndigo,
          ],
        ),
        TraditionalFood(
          id: 'food-04',
          name: 'Banarasi Tamatar Chaat',
          region: 'Varanasi',
          state: 'Uttar Pradesh',
          mealType: 'Evening Street Classic',
          prepTime: '20 mins',
          description:
              'Tangy clay-pot mashed tomatoes simmered with ginger, roasted cumin, and tamarind, topped with crisp namakpara.',
          ingredients: [
            '4 ripe tomatoes & 2 boiled potatoes',
            '1 tbsp tamarind pulp & black salt',
            'Roasted cumin, ginger & garam masala',
            'Crisp namakpara & fresh coriander',
          ],
          steps: [
            'Sauté ginger and spices in ghee, then mash in tomatoes and potatoes.',
            'Simmer with tamarind water and black salt until glossy.',
            'Serve hot in kulhads topped with namakpara and coriander.',
          ],
          palette: [
            AppColors.roseMadder,
            AppColors.saffronGold,
            AppColors.midnightIndigo,
          ],
        ),
      ];

  List<ArtisanCraft> getArtsAndCrafts() => const <ArtisanCraft>[
        ArtisanCraft(
          id: 'craft-01',
          name: 'Jaipur Blue Pottery',
          craftType: 'Pottery',
          region: 'Jaipur',
          state: 'Rajasthan',
          material: 'Quartz Stone Powder & Glass Glaze',
          technique: 'Hand-molded dough-like paste fired at low temperature',
          description:
              'Turquoise and cobalt floral motifs painted with mineral oxides onto translucent quartz-based pottery without using clay.',
          palette: [
            AppColors.deepIndigo,
            AppColors.warmIvory,
            AppColors.saffronGold,
          ],
        ),
        ArtisanCraft(
          id: 'craft-02',
          name: 'Molela Terracotta Plaques',
          craftType: 'Pottery & Clay',
          region: 'Molela',
          state: 'Rajasthan',
          material: 'Riverbank Clay & Donkey-Dung Temper',
          technique: 'Hollow-relief hand sculpting and open-kiln firing',
          description:
              'Votive relief plaques depicting folk deities, rural processions, and nature spirits sculpted from local river clay.',
          palette: [
            AppColors.terracotta,
            AppColors.rawLinen,
            AppColors.loomCharcoal,
          ],
        ),
        ArtisanCraft(
          id: 'craft-03',
          name: 'Channapatna Lacquerware',
          craftType: 'Woodcraft',
          region: 'Channapatna',
          state: 'Karnataka',
          material: 'Ivory Wood & Vegetable Lac Dyes',
          technique: 'Lathe turning with natural lac friction polishing',
          description:
              'Smooth, child-safe wooden toys and vessels colored with turmeric, indigo, and kumkum-derived natural lac.',
          palette: [
            AppColors.saffronGold,
            AppColors.roseMadder,
            AppColors.sageLeaf,
          ],
        ),
        ArtisanCraft(
          id: 'craft-04',
          name: 'Kondapalli Wooden Toys',
          craftType: 'Handicraft',
          region: 'Kondapalli',
          state: 'Andhra Pradesh',
          material: 'Tella Poniki Softwood & Tamarind Paste',
          technique: 'Hand carving, sawdust-paste joining, and natural pigmenting',
          description:
              'Lightweight carved figurines celebrating village artisans, dancers, and mythological stories.',
          palette: [
            AppColors.terracotta,
            AppColors.saffronGold,
            AppColors.deepIndigo,
          ],
        ),
      ];

  List<HistoricalPlace> getHistoricalPlaces() => const <HistoricalPlace>[
        HistoricalPlace(
          id: 'hist-01',
          name: 'Brihadeeswarar Temple',
          city: 'Thanjavur',
          state: 'Tamil Nadu',
          era: '1010 CE • Chola Dynasty',
          architectureStyle: 'Dravidian Granite Architecture',
          unescoSite: true,
          description:
              'Built by Raja Raja Chola I, this towering granite temple features intricate stone carvings, frescoes, and proportions that inspired temple-border silk motifs.',
          palette: [
            AppColors.terracotta,
            AppColors.saffronGold,
            AppColors.loomCharcoal,
          ],
        ),
        HistoricalPlace(
          id: 'hist-02',
          name: 'Hampi Group of Monuments',
          city: 'Hampi',
          state: 'Karnataka',
          era: '14th–16th Century • Vijayanagara',
          architectureStyle: 'Vijayanagara Stone & Pillared Halls',
          unescoSite: true,
          description:
              'Sprawling boulder-strewn capital famed for the Vittala Temple stone chariot, musical pillars, and historic royal bazaars.',
          palette: [
            AppColors.saffronGold,
            AppColors.wovenSand,
            AppColors.deepIndigo,
          ],
        ),
        HistoricalPlace(
          id: 'hist-03',
          name: 'Rani ki Vav Stepwell',
          city: 'Patan',
          state: 'Gujarat',
          era: '11th Century • Solanki Dynasty',
          architectureStyle: 'Maru-Gurjara Subterranean Stepwell',
          unescoSite: true,
          description:
              'An inverted seven-story subterranean monument adorned with over 500 sculptures, echoing the geometric precision of Patan Patola weaves.',
          palette: [
            AppColors.deepIndigo,
            AppColors.rawLinen,
            AppColors.terracotta,
          ],
        ),
        HistoricalPlace(
          id: 'hist-04',
          name: 'Amer Fort & Sheesh Mahal',
          city: 'Jaipur',
          state: 'Rajasthan',
          era: '1592 CE • Rajputana',
          architectureStyle: 'Rajput & Mughal Sandstone',
          unescoSite: true,
          description:
              'Hilltop sandstone and marble citadel overlooking Maota Lake, celebrated for its mirror-inlaid halls and latticework.',
          palette: [
            AppColors.roseMadder,
            AppColors.saffronGold,
            AppColors.rawLinen,
          ],
        ),
      ];

  List<GalleryItem> getGalleryItems() => const <GalleryItem>[
        GalleryItem(
          id: 'gal-01',
          title: 'Temple Border Korvai',
          category: 'Handloom Heritage',
          location: 'Kanchipuram',
          state: 'Tamil Nadu',
          weaveStructure: 'Jacquard Motif',
          caption:
              'Three-shuttle interlocking silk border inspired by Pallava temple gopurams.',
          palette: [
            AppColors.terracotta,
            AppColors.saffronGold,
            AppColors.deepIndigo,
          ],
        ),
        GalleryItem(
          id: 'gal-02',
          title: 'Pochampally Diamond Ikat',
          category: 'Weaving Craft',
          location: 'Pochampally',
          state: 'Telangana',
          weaveStructure: 'Double Ikat',
          caption:
              'Resist-dyed warp and weft threads aligned on traditional pit looms.',
          palette: [
            AppColors.deepIndigo,
            AppColors.rawLinen,
            AppColors.roseMadder,
          ],
        ),
        GalleryItem(
          id: 'gal-03',
          title: 'Jaipur Cobalt Glaze',
          category: 'Pottery & Art',
          location: 'Jaipur',
          state: 'Rajasthan',
          weaveStructure: 'Twill Weave',
          caption:
              'Hand-painted quartz pottery fired with turquoise and cobalt mineral oxides.',
          palette: [
            AppColors.deepIndigo,
            AppColors.warmIvory,
            AppColors.saffronGold,
          ],
        ),
        GalleryItem(
          id: 'gal-04',
          title: 'Vittala Stone Chariot',
          category: 'Monument',
          location: 'Hampi',
          state: 'Karnataka',
          weaveStructure: 'Jacquard Motif',
          caption:
              'Iconic Vijayanagara granite shrine celebrated for its carved stone wheels.',
          palette: [
            AppColors.saffronGold,
            AppColors.wovenSand,
            AppColors.deepIndigo,
          ],
        ),
        GalleryItem(
          id: 'gal-05',
          title: 'Kullu Kinnauri Bands',
          category: 'Mountain Textile',
          location: 'Kullu Valley',
          state: 'Himachal Pradesh',
          weaveStructure: 'Twill Weave',
          caption:
              'Geometric Himalayan wool borders woven in natural mineral tones.',
          palette: [
            AppColors.sageLeaf,
            AppColors.saffronGold,
            AppColors.loomCharcoal,
          ],
        ),
        GalleryItem(
          id: 'gal-06',
          title: 'Rani ki Vav Geometry',
          category: 'Monument',
          location: 'Patan',
          state: 'Gujarat',
          weaveStructure: 'Plain Weave',
          caption:
              'Subterranean stepwell terraces mirroring Patan Patola grid symmetry.',
          palette: [
            AppColors.terracotta,
            AppColors.rawLinen,
            AppColors.deepIndigo,
          ],
        ),
      ];
}
