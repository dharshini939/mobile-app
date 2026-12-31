import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/artisan_craft.dart';
import '../../data/models/festival_celebration.dart';
import '../../data/models/gallery_item.dart';
import '../../data/models/heritage_tradition.dart';
import '../../data/models/historical_place.dart';
import '../../data/models/traditional_food.dart';
import '../../data/models/village_tradition.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/brand_badge.dart';
import '../../shared/widgets/craft_stat_pill.dart';
import '../../shared/widgets/responsive_layout.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';

/// Showcases Indian culture, regional handloom heritage, GI-tagged weaving
/// traditions, and natural dye stories.
class CultureScreen extends StatefulWidget {
  const CultureScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
    required this.onExploreDiscover,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;
  final VoidCallback onExploreDiscover;

  @override
  State<CultureScreen> createState() => _CultureScreenState();
}

enum _CultureTab { heritage, villages, festivals, food, crafts, monuments, gallery }

class _CultureScreenState extends State<CultureScreen> {
  final MockWeavoraRepository _repository = const MockWeavoraRepository();
  final TextEditingController _searchController = TextEditingController();
  String _selectedState = 'All States';
  String _searchQuery = '';
  _CultureTab _activeTab = _CultureTab.heritage;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showGalleryLightbox(GalleryItem item) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.lg),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeaveArtworkBox(
                structure: item.weaveStructure,
                palette: item.palette,
                height: 220,
                density: 14,
                borderRadius: 0,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CraftStatPill(
                        icon: Icons.photo_library_outlined,
                        label: item.category,
                        backgroundColor: AppColors.saffronGold,
                        foregroundColor: AppColors.loomCharcoal,
                      ),
                      IconButton(
                        tooltip: 'Close',
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withAlpha(140),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(Icons.close_rounded, size: 18),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${item.location}, ${item.state}',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      item.caption,
                      style: textTheme.bodyMedium?.copyWith(height: 1.45),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMonumentDetail(HistoricalPlace place) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeaveArtworkBox(
                structure: 'Jacquard Motif',
                palette: place.palette,
                height: 112,
                density: 13,
                borderRadius: AppRadii.md,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CraftStatPill(
                        icon: Icons.account_balance_outlined,
                        label: '${place.city}, ${place.state}',
                        backgroundColor: Colors.black.withAlpha(145),
                        foregroundColor: Colors.white,
                      ),
                      if (place.unescoSite)
                        const CraftStatPill(
                          icon: Icons.public_rounded,
                          label: 'UNESCO Heritage',
                          backgroundColor: AppColors.saffronGold,
                          foregroundColor: AppColors.loomCharcoal,
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                place.name,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                place.era,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              CraftStatPill(
                icon: Icons.architecture_outlined,
                label: place.architectureStyle,
                backgroundColor: colorScheme.secondaryContainer,
                foregroundColor: colorScheme.secondary,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                place.description,
                style: textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    widget.onExploreDiscover();
                  },
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore Regional Crafts'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCraftDetail(ArtisanCraft craft) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeaveArtworkBox(
                structure: 'Twill Weave',
                palette: craft.palette,
                height: 112,
                density: 12,
                borderRadius: AppRadii.md,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: CraftStatPill(
                      icon: Icons.palette_outlined,
                      label: '${craft.region}, ${craft.state}',
                      backgroundColor: Colors.black.withAlpha(145),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                craft.name,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  CraftStatPill(
                    icon: Icons.category_outlined,
                    label: craft.craftType,
                    backgroundColor: colorScheme.primaryContainer,
                    foregroundColor: colorScheme.onPrimaryContainer,
                  ),
                  CraftStatPill(
                    icon: Icons.layers_outlined,
                    label: craft.material,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Technique',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                craft.technique,
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                craft.description,
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    widget.onExploreDiscover();
                  },
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore Artisan Marketplace'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showFoodRecipe(TraditionalFood food) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          minChildSize: 0.45,
          maxChildSize: 0.9,
          builder: (_, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.xl,
              ),
              children: [
                WeaveArtworkBox(
                  structure: 'Plain Weave',
                  palette: food.palette,
                  height: 112,
                  density: 12,
                  borderRadius: AppRadii.md,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: CraftStatPill(
                        icon: Icons.restaurant_outlined,
                        label: '${food.region}, ${food.state}',
                        backgroundColor: Colors.black.withAlpha(145),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  food.name,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    CraftStatPill(
                      icon: Icons.schedule,
                      label: food.prepTime,
                    ),
                    CraftStatPill(
                      icon: Icons.local_dining_outlined,
                      label: food.mealType,
                      backgroundColor: colorScheme.primaryContainer,
                      foregroundColor: colorScheme.onPrimaryContainer,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  food.description,
                  style: textTheme.bodyMedium?.copyWith(height: 1.45),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Ingredients',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                ...food.ingredients.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('• $item', style: textTheme.bodySmall),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Traditional Preparation',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                ...List.generate(
                  food.steps.length,
                  (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      '${i + 1}. ${food.steps[i]}',
                      style: textTheme.bodySmall?.copyWith(height: 1.4),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showFestivalDetail(FestivalCelebration festival) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeaveArtworkBox(
                structure: 'Jacquard Motif',
                palette: festival.palette,
                height: 112,
                density: 13,
                borderRadius: AppRadii.md,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: CraftStatPill(
                      icon: Icons.celebration_outlined,
                      label: '${festival.state} • ${festival.monthSeason}',
                      backgroundColor: Colors.black.withAlpha(145),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                festival.name,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              CraftStatPill(
                icon: Icons.checkroom_outlined,
                label: festival.textileHighlight,
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                festival.description,
                style: textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    widget.onExploreDiscover();
                  },
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore Festive Weaves'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showVillageDetail(VillageTradition village) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeaveArtworkBox(
                structure: 'Plain Weave',
                palette: village.palette,
                height: 112,
                density: 12,
                borderRadius: AppRadii.md,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: CraftStatPill(
                      icon: Icons.cottage_outlined,
                      label: '${village.village}, ${village.state}',
                      backgroundColor: Colors.black.withAlpha(145),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                village.title,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  CraftStatPill(
                    icon: Icons.schedule,
                    label: village.dailyRhythm,
                  ),
                  CraftStatPill(
                    icon: Icons.wb_sunny_outlined,
                    label: village.seasonality,
                    backgroundColor: colorScheme.secondaryContainer,
                    foregroundColor: colorScheme.secondary,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                village.description,
                style: textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    widget.onExploreDiscover();
                  },
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore Village Crafts'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showTraditionDetail(HeritageTradition tradition) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeaveArtworkBox(
                structure: tradition.weaveStructure,
                palette: tradition.palette,
                height: 120,
                density: 14,
                borderRadius: AppRadii.md,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: CraftStatPill(
                      icon: Icons.location_on_outlined,
                      label: '${tradition.region}, ${tradition.state}',
                      backgroundColor: Colors.black.withAlpha(145),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                tradition.title,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                tradition.era,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Craft Technique',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                tradition.craftTechnique,
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Cultural Significance',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                tradition.culturalSignificance,
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    widget.onExploreDiscover();
                  },
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore Related Textiles'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final allTraditions = _repository.getHeritageTraditions();
    final allVillages = _repository.getVillageTraditions();
    final allFestivals = _repository.getFestivals();
    final allFoods = _repository.getTraditionalFoods();
    final allCrafts = _repository.getArtsAndCrafts();
    final allMonuments = _repository.getHistoricalPlaces();
    final allGallery = _repository.getGalleryItems();
    final states = <String>[
      'All States',
      ...{
        ...allTraditions.map((t) => t.state),
        ...allVillages.map((v) => v.state),
        ...allFestivals.map((f) => f.state),
        ...allFoods.map((food) => food.state),
        ...allCrafts.map((craft) => craft.state),
        ...allMonuments.map((m) => m.state),
        ...allGallery.map((g) => g.state),
      },
    ];

    final q = _searchQuery.trim().toLowerCase();

    final traditions = allTraditions.where((t) {
      final matchesState =
          _selectedState == 'All States' || t.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.region.toLowerCase().contains(q) ||
          t.state.toLowerCase().contains(q) ||
          t.craftTechnique.toLowerCase().contains(q) ||
          t.culturalSignificance.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    final villages = allVillages.where((v) {
      final matchesState =
          _selectedState == 'All States' || v.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          v.title.toLowerCase().contains(q) ||
          v.village.toLowerCase().contains(q) ||
          v.state.toLowerCase().contains(q) ||
          v.practiceType.toLowerCase().contains(q) ||
          v.description.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    final festivals = allFestivals.where((f) {
      final matchesState =
          _selectedState == 'All States' || f.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          f.name.toLowerCase().contains(q) ||
          f.state.toLowerCase().contains(q) ||
          f.celebrationType.toLowerCase().contains(q) ||
          f.textileHighlight.toLowerCase().contains(q) ||
          f.description.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    final foods = allFoods.where((food) {
      final matchesState =
          _selectedState == 'All States' || food.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          food.name.toLowerCase().contains(q) ||
          food.region.toLowerCase().contains(q) ||
          food.state.toLowerCase().contains(q) ||
          food.mealType.toLowerCase().contains(q) ||
          food.description.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    final crafts = allCrafts.where((craft) {
      final matchesState =
          _selectedState == 'All States' || craft.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          craft.name.toLowerCase().contains(q) ||
          craft.region.toLowerCase().contains(q) ||
          craft.state.toLowerCase().contains(q) ||
          craft.craftType.toLowerCase().contains(q) ||
          craft.material.toLowerCase().contains(q) ||
          craft.description.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    final monuments = allMonuments.where((m) {
      final matchesState =
          _selectedState == 'All States' || m.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          m.name.toLowerCase().contains(q) ||
          m.city.toLowerCase().contains(q) ||
          m.state.toLowerCase().contains(q) ||
          m.era.toLowerCase().contains(q) ||
          m.architectureStyle.toLowerCase().contains(q) ||
          m.description.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    final galleryItems = allGallery.where((g) {
      final matchesState =
          _selectedState == 'All States' || g.state == _selectedState;
      final matchesQuery = q.isEmpty ||
          g.title.toLowerCase().contains(q) ||
          g.category.toLowerCase().contains(q) ||
          g.location.toLowerCase().contains(q) ||
          g.state.toLowerCase().contains(q) ||
          g.caption.toLowerCase().contains(q);
      return matchesState && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Navigation Menu',
          onPressed: widget.onOpenMenu,
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const BrandBadge(),
        actions: [
          IconButton(
            tooltip: 'Quick Navigation',
            onPressed: widget.onOpenQuickMenu,
            icon: const Icon(Icons.apps_rounded),
          ),
          IconButton(
            tooltip: widget.isDarkMode ? 'Light Theme' : 'Dark Theme',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.xs,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.terracotta, AppColors.midnightIndigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppRadii.lg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CraftStatPill(
                  icon: Icons.temple_hindu_outlined,
                  label: 'Indian Handloom Heritage',
                  backgroundColor: AppColors.saffronGold,
                  foregroundColor: AppColors.loomCharcoal,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Living Threads of India',
                  style: textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Explore centuries-old GI-tagged weaving lineages, regional motifs, and natural dye traditions preserved by Indian artisan communities.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rawLinen.withAlpha(225),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Search heritage, villages, festivals, food, crafts, places...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear Search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SegmentedButton<_CultureTab>(
            segments: const <ButtonSegment<_CultureTab>>[
              ButtonSegment<_CultureTab>(
                value: _CultureTab.heritage,
                icon: Icon(Icons.temple_hindu_outlined),
                label: Text('Heritage'),
              ),
              ButtonSegment<_CultureTab>(
                value: _CultureTab.villages,
                icon: Icon(Icons.cottage_outlined),
                label: Text('Villages'),
              ),
              ButtonSegment<_CultureTab>(
                value: _CultureTab.festivals,
                icon: Icon(Icons.celebration_outlined),
                label: Text('Festivals'),
              ),
              ButtonSegment<_CultureTab>(
                value: _CultureTab.food,
                icon: Icon(Icons.restaurant_outlined),
                label: Text('Food'),
              ),
              ButtonSegment<_CultureTab>(
                value: _CultureTab.crafts,
                icon: Icon(Icons.palette_outlined),
                label: Text('Crafts'),
              ),
              ButtonSegment<_CultureTab>(
                value: _CultureTab.monuments,
                icon: Icon(Icons.account_balance_outlined),
                label: Text('Places'),
              ),
              ButtonSegment<_CultureTab>(
                value: _CultureTab.gallery,
                icon: Icon(Icons.photo_library_outlined),
                label: Text('Gallery'),
              ),
            ],
            selected: <_CultureTab>{_activeTab},
            onSelectionChanged: (selection) {
              setState(() => _activeTab = selection.first);
            },
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: states.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final state = states[index];
                return ChoiceChip(
                  label: Text(state),
                  selected: _selectedState == state,
                  onSelected: (_) => setState(() => _selectedState = state),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (_activeTab == _CultureTab.heritage) ...[
            SectionHeader(
              title: 'Cultural & Heritage Lineages',
              subtitle: '${traditions.length} regional traditions documented',
            ),
            const SizedBox(height: AppSpacing.md),
            ...traditions.map(
              (tradition) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showTraditionDetail(tradition),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: tradition.weaveStructure,
                          palette: tradition.palette,
                          height: 92,
                          density: 13,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CraftStatPill(
                                  icon: Icons.location_on_outlined,
                                  label:
                                      '${tradition.region}, ${tradition.state}',
                                  backgroundColor: Colors.black.withAlpha(145),
                                  foregroundColor: Colors.white,
                                ),
                                if (tradition.giTagged)
                                  const CraftStatPill(
                                    icon: Icons.verified_rounded,
                                    label: 'GI Tagged',
                                    backgroundColor: AppColors.saffronGold,
                                    foregroundColor: AppColors.loomCharcoal,
                                  ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tradition.title,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                tradition.era,
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                tradition.culturalSignificance,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else if (_activeTab == _CultureTab.villages) ...[
            SectionHeader(
              title: 'Village Lifestyle & Practices',
              subtitle: '${villages.length} living rural craft traditions',
            ),
            const SizedBox(height: AppSpacing.md),
            ...villages.map(
              (village) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showVillageDetail(village),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: 'Plain Weave',
                          palette: village.palette,
                          height: 82,
                          density: 12,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CraftStatPill(
                                  icon: Icons.cottage_outlined,
                                  label: '${village.village}, ${village.state}',
                                  backgroundColor: Colors.black.withAlpha(145),
                                  foregroundColor: Colors.white,
                                ),
                                CraftStatPill(
                                  icon: Icons.schedule,
                                  label: village.dailyRhythm,
                                  backgroundColor: AppColors.saffronGold,
                                  foregroundColor: AppColors.loomCharcoal,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                village.title,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${village.practiceType} • ${village.seasonality}',
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                village.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else if (_activeTab == _CultureTab.food) ...[
            SectionHeader(
              title: 'Traditional Festivals & Celebrations',
              subtitle: '${festivals.length} regional celebrations',
            ),
            const SizedBox(height: AppSpacing.md),
            ...festivals.map(
              (festival) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showFestivalDetail(festival),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: 'Jacquard Motif',
                          palette: festival.palette,
                          height: 82,
                          density: 12,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CraftStatPill(
                                  icon: Icons.location_on_outlined,
                                  label: festival.state,
                                  backgroundColor: Colors.black.withAlpha(145),
                                  foregroundColor: Colors.white,
                                ),
                                CraftStatPill(
                                  icon: Icons.calendar_month_outlined,
                                  label: festival.monthSeason,
                                  backgroundColor: AppColors.saffronGold,
                                  foregroundColor: AppColors.loomCharcoal,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                festival.name,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${festival.celebrationType} • ${festival.textileHighlight}',
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                festival.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else if (_activeTab == _CultureTab.food) ...[
            SectionHeader(
              title: 'Regional Food & Traditional Recipes',
              subtitle: '${foods.length} heritage dishes & recipes',
            ),
            const SizedBox(height: AppSpacing.md),
            ...foods.map(
              (food) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showFoodRecipe(food),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: 'Plain Weave',
                          palette: food.palette,
                          height: 82,
                          density: 12,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CraftStatPill(
                                  icon: Icons.location_on_outlined,
                                  label: '${food.region}, ${food.state}',
                                  backgroundColor: Colors.black.withAlpha(145),
                                  foregroundColor: Colors.white,
                                ),
                                CraftStatPill(
                                  icon: Icons.schedule,
                                  label: food.prepTime,
                                  backgroundColor: AppColors.saffronGold,
                                  foregroundColor: AppColors.loomCharcoal,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                food.name,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${food.mealType} • ${food.ingredients.length} ingredients',
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                food.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else if (_activeTab == _CultureTab.crafts) ...[
            SectionHeader(
              title: 'Traditional Arts, Pottery & Handicrafts',
              subtitle: '${crafts.length} regional craft forms',
            ),
            const SizedBox(height: AppSpacing.md),
            ...crafts.map(
              (craft) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showCraftDetail(craft),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: 'Twill Weave',
                          palette: craft.palette,
                          height: 82,
                          density: 12,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CraftStatPill(
                                  icon: Icons.location_on_outlined,
                                  label: '${craft.region}, ${craft.state}',
                                  backgroundColor: Colors.black.withAlpha(145),
                                  foregroundColor: Colors.white,
                                ),
                                CraftStatPill(
                                  icon: Icons.palette_outlined,
                                  label: craft.craftType,
                                  backgroundColor: AppColors.saffronGold,
                                  foregroundColor: AppColors.loomCharcoal,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                craft.name,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                craft.material,
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                craft.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else if (_activeTab == _CultureTab.monuments) ...[
            SectionHeader(
              title: 'Historical Places & Monuments',
              subtitle: '${monuments.length} iconic heritage sites',
            ),
            const SizedBox(height: AppSpacing.md),
            ...monuments.map(
              (place) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showMonumentDetail(place),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: 'Jacquard Motif',
                          palette: place.palette,
                          height: 82,
                          density: 12,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CraftStatPill(
                                  icon: Icons.location_on_outlined,
                                  label: '${place.city}, ${place.state}',
                                  backgroundColor: Colors.black.withAlpha(145),
                                  foregroundColor: Colors.white,
                                ),
                                if (place.unescoSite)
                                  const CraftStatPill(
                                    icon: Icons.public_rounded,
                                    label: 'UNESCO',
                                    backgroundColor: AppColors.saffronGold,
                                    foregroundColor: AppColors.loomCharcoal,
                                  ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                place.name,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${place.era} • ${place.architectureStyle}',
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                place.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else ...[
            SectionHeader(
              title: 'Cultural Heritage Gallery',
              subtitle: '${galleryItems.length} curated visual artworks',
            ),
            const SizedBox(height: AppSpacing.md),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: galleryItems.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: ResponsiveLayout.gridColumns(
                  context,
                  compact: 2,
                  tablet: 3,
                ),
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                childAspectRatio:
                    ResponsiveLayout.isCompact(context) ? 0.78 : 0.86,
              ),
              itemBuilder: (context, index) {
                final item = galleryItems[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _showGalleryLightbox(item),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WeaveArtworkBox(
                          structure: item.weaveStructure,
                          palette: item.palette,
                          height: 110,
                          density: 12,
                          borderRadius: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: CraftStatPill(
                                icon: Icons.photo_outlined,
                                label: item.category,
                                backgroundColor: Colors.black.withAlpha(140),
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${item.location}, ${item.state}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
