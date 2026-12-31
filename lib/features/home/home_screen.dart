import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/artisan.dart';
import '../../data/models/textile_product.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/brand_badge.dart';
import '../../shared/widgets/craft_stat_pill.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';
import '../discover/product_detail_screen.dart';

/// Editorial Home page introducing Weavora, its craft mission, handloom
/// collections, artisan clusters, and interactive Weave Studio.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.savedProductIds,
    required this.onToggleSaved,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
    required this.onExploreDiscover,
    required this.onSelectCategoryAndExplore,
    required this.onOpenArtisans,
    required this.onOpenStudio,
  });

  final Set<String> savedProductIds;
  final ValueChanged<String> onToggleSaved;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;
  final VoidCallback onExploreDiscover;
  final ValueChanged<String> onSelectCategoryAndExplore;
  final VoidCallback onOpenArtisans;
  final VoidCallback onOpenStudio;

  static const List<_CraftTileData> _craftShowcase = <_CraftTileData>[
    _CraftTileData(
      title: 'Handloom Sarees',
      subtitle: 'Korvai & Zari Silks',
      structure: 'Jacquard Motif',
      palette: [AppColors.terracotta, AppColors.saffronGold, AppColors.deepIndigo],
    ),
    _CraftTileData(
      title: 'Ikat & Patola',
      subtitle: 'Resist-Dyed Geometrics',
      structure: 'Double Ikat',
      palette: [AppColors.deepIndigo, AppColors.rawLinen, AppColors.roseMadder],
    ),
    _CraftTileData(
      title: 'Khadi & Linen',
      subtitle: 'Handspun Breathable',
      structure: 'Plain Weave',
      palette: [AppColors.sageLeaf, AppColors.rawLinen, AppColors.mutedTaupe],
    ),
    _CraftTileData(
      title: 'Artisan Shawls',
      subtitle: 'Himalayan Wool Craft',
      structure: 'Twill Weave',
      palette: [AppColors.roseMadder, AppColors.saffronGold, AppColors.loomCharcoal],
    ),
  ];

  void _openProductDetail(BuildContext context, TextileProduct product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(
          product: product,
          isSaved: savedProductIds.contains(product.id),
          onToggleSaved: () => onToggleSaved(product.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const repository = MockWeavoraRepository();
    final products = repository.getProducts();
    final artisans = repository.getArtisans();
    final spotlightProduct = products.first;
    final spotlightArtisan = artisans.first;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Navigation Menu',
          onPressed: onOpenMenu,
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const BrandBadge(),
        actions: [
          IconButton(
            tooltip: 'Quick Navigation',
            onPressed: onOpenQuickMenu,
            icon: const Icon(Icons.apps_rounded),
          ),
          IconButton(
            tooltip: isDarkMode ? 'Light Theme' : 'Dark Theme',
            onPressed: onToggleTheme,
            icon: Icon(
              isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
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
          _HeroIntroCard(
            onExploreDiscover: onExploreDiscover,
            onOpenStudio: onOpenStudio,
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(
            title: 'Why Weavora',
            subtitle: 'Built for authentic handloom storytelling and craft',
          ),
          const SizedBox(height: AppSpacing.sm),
          const Row(
            children: [
              Expanded(
                child: _PillarCard(
                  icon: Icons.verified_outlined,
                  title: 'Direct Looms',
                  caption: 'Verified artisan collectives',
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _PillarCard(
                  icon: Icons.grid_4x4_rounded,
                  title: 'Weave Studio',
                  caption: 'Live warp & dye design',
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _PillarCard(
                  icon: Icons.history_edu_outlined,
                  title: 'Provenance',
                  caption: 'Loom hours & origin trace',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Explore by Craft',
            subtitle: 'Tap a tradition to browse handwoven pieces',
            actionLabel: 'View All',
            onActionTap: onExploreDiscover,
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 146,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _craftShowcase.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final craft = _craftShowcase[index];
                return SizedBox(
                  width: 158,
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => onSelectCategoryAndExplore(craft.title),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WeaveArtworkBox(
                            structure: craft.structure,
                            palette: craft.palette,
                            height: 76,
                            density: 10,
                            borderRadius: 0,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  craft.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  craft.subtitle,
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
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'This Week on the Loom',
            subtitle: 'Signature heirloom featured by our curators',
            actionLabel: 'Browse Feed',
            onActionTap: onExploreDiscover,
          ),
          const SizedBox(height: AppSpacing.sm),
          _SpotlightProductCard(
            product: spotlightProduct,
            isSaved: savedProductIds.contains(spotlightProduct.id),
            onToggleSaved: () => onToggleSaved(spotlightProduct.id),
            onTap: () => _openProductDetail(context, spotlightProduct),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Featured Artisan Guild',
            subtitle: 'Meet the master weavers behind every thread',
            actionLabel: 'All Clusters',
            onActionTap: onOpenArtisans,
          ),
          const SizedBox(height: AppSpacing.sm),
          _ArtisanSpotlightCard(
            artisan: spotlightArtisan,
            onTap: onOpenArtisans,
          ),
          const SizedBox(height: AppSpacing.lg),
          _StudioInviteBanner(onOpenStudio: onOpenStudio),
        ],
      ),
    );
  }
}

class _HeroIntroCard extends StatelessWidget {
  const _HeroIntroCard({
    required this.onExploreDiscover,
    required this.onOpenStudio,
  });

  final VoidCallback onExploreDiscover;
  final VoidCallback onOpenStudio;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: WeavePatternPainter(
                structure: 'Double Ikat',
                palette: const [
                  AppColors.terracotta,
                  AppColors.midnightIndigo,
                  AppColors.saffronGold,
                ],
                density: 15,
                showThreadGrid: false,
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.midnightIndigo.withAlpha(235),
                    AppColors.deepIndigo.withAlpha(215),
                    AppColors.terracotta.withAlpha(190),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CraftStatPill(
                  icon: Icons.auto_awesome,
                  label: 'Welcome to Weavora',
                  backgroundColor: AppColors.saffronGold,
                  foregroundColor: AppColors.loomCharcoal,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Where Heritage Looms Meet Modern Design',
                  style: textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    height: 1.18,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Discover authentic handwoven textiles from verified artisan clusters, trace every loom hour, and compose custom motifs in the Weave Studio.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.rawLinen.withAlpha(230),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    FilledButton.icon(
                      onPressed: onExploreDiscover,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.saffronGold,
                        foregroundColor: AppColors.loomCharcoal,
                      ),
                      icon: const Icon(Icons.explore_outlined),
                      label: const Text('Explore Handloom'),
                    ),
                    OutlinedButton.icon(
                      onPressed: onOpenStudio,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withAlpha(170)),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                      ),
                      icon: const Icon(Icons.grid_on_outlined),
                      label: const Text('Weave Studio'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({
    required this.icon,
    required this.title,
    required this.caption,
  });

  final IconData icon;
  final String title;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              child: Icon(icon, size: 18, color: colorScheme.primary),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              title,
              style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              caption,
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpotlightProductCard extends StatelessWidget {
  const _SpotlightProductCard({
    required this.product,
    required this.isSaved,
    required this.onToggleSaved,
    required this.onTap,
  });

  final TextileProduct product;
  final bool isSaved;
  final VoidCallback onToggleSaved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WeaveArtworkBox(
              structure: product.weaveStructure,
              palette: product.palette,
              height: 150,
              density: 13,
              borderRadius: 0,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CraftStatPill(
                      icon: Icons.schedule,
                      label: AppFormatters.formatLoomHours(product.loomHours),
                      backgroundColor: Colors.black.withAlpha(145),
                      foregroundColor: Colors.white,
                    ),
                    Material(
                      color: Colors.black.withAlpha(140),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onToggleSaved,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: isSaved ? AppColors.saffronGold : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${product.artisanName} • ${product.originRegion}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    AppFormatters.formatInr(product.priceInr),
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArtisanSpotlightCard extends StatelessWidget {
  const _ArtisanSpotlightCard({
    required this.artisan,
    required this.onTap,
  });

  final Artisan artisan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: colorScheme.secondaryContainer,
                child: Text(
                  artisan.name.substring(0, 1),
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.secondary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      artisan.name,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${artisan.cluster} • ${artisan.yearsExperience} yrs craft',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      artisan.craftSpecialty,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudioInviteBanner extends StatelessWidget {
  const _StudioInviteBanner({required this.onOpenStudio});

  final VoidCallback onOpenStudio;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.terracotta, AppColors.deepIndigo],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Design Your Own Weave',
                  style: textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Experiment with warp density, twill/ikat structures, and natural dye palettes.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rawLinen.withAlpha(225),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          FilledButton(
            onPressed: onOpenStudio,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.warmIvory,
              foregroundColor: AppColors.loomCharcoal,
            ),
            child: const Text('Try Studio'),
          ),
        ],
      ),
    );
  }
}

class _CraftTileData {
  const _CraftTileData({
    required this.title,
    required this.subtitle,
    required this.structure,
    required this.palette,
  });

  final String title;
  final String subtitle;
  final String structure;
  final List<Color> palette;
}
