import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/artisan.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/craft_stat_pill.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';

/// Directory of verified handloom clusters and master artisan guilds.
class ArtisansScreen extends StatefulWidget {
  const ArtisansScreen({
    super.key,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
  });

  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;

  @override
  State<ArtisansScreen> createState() => _ArtisansScreenState();
}

class _ArtisansScreenState extends State<ArtisansScreen> {
  final MockWeavoraRepository _repository = const MockWeavoraRepository();
  String _selectedRegion = 'All Regions';

  void _showArtisanStory(Artisan artisan) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.xs,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: colorScheme.primaryContainer,
                    child: Text(
                      artisan.name.substring(0, 1),
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.primary,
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
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '${artisan.cluster} • ${artisan.location}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  CraftStatPill(
                    icon: Icons.verified_rounded,
                    label: 'Verified Craft Cluster',
                    backgroundColor: colorScheme.secondaryContainer,
                    foregroundColor: colorScheme.secondary,
                  ),
                  CraftStatPill(
                    icon: Icons.history_edu,
                    label: '${artisan.yearsExperience} yrs heritage',
                  ),
                  CraftStatPill(
                    icon: Icons.grid_view_rounded,
                    label: '${artisan.activeLooms} active looms',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                artisan.bio,
                style: textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      SnackBar(
                        content: Text('Following ${artisan.name}.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.handshake_outlined),
                  label: const Text('Connect with Guild'),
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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final allArtisans = _repository.getArtisans();
    final regions = <String>[
      'All Regions',
      ...allArtisans.map((a) => a.location),
    ];

    final artisans = _selectedRegion == 'All Regions'
        ? allArtisans
        : allArtisans.where((a) => a.location == _selectedRegion).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Navigation Menu',
          onPressed: widget.onOpenMenu,
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const Text('Artisans & Clusters'),
        actions: [
          IconButton(
            tooltip: 'Quick Navigation',
            onPressed: widget.onOpenQuickMenu,
            icon: const Icon(Icons.apps_rounded),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.deepIndigo, AppColors.midnightIndigo],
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
                      const CraftStatPill(
                        icon: Icons.verified_user_outlined,
                        label: 'Fair Loom Direct',
                        backgroundColor: AppColors.saffronGold,
                        foregroundColor: AppColors.loomCharcoal,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        '70+ Active Pit & Frame Looms',
                        style: textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Every creation connects directly with regional weaving collectives.',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.rawLinen.withAlpha(215),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                const Icon(
                  Icons.workspaces_outline,
                  size: 46,
                  color: AppColors.saffronGold,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: regions.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final region = regions[index];
                return ChoiceChip(
                  label: Text(region),
                  selected: _selectedRegion == region,
                  onSelected: (_) => setState(() => _selectedRegion = region),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Master Weaver Collectives',
            subtitle: '${artisans.length} verified clusters',
          ),
          const SizedBox(height: AppSpacing.md),
          ...artisans.map(
            (artisan) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _showArtisanStory(artisan),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WeaveArtworkBox(
                        structure: 'Twill Weave',
                        palette: artisan.signaturePalette,
                        height: 68,
                        density: 16,
                        borderRadius: 0,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: colorScheme.primaryContainer,
                                  child: Text(
                                    artisan.name.substring(0, 1),
                                    style: TextStyle(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        artisan.name,
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      Text(
                                        '${artisan.cluster} • ${artisan.location}',
                                        style: textTheme.bodySmall?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                CraftStatPill(
                                  icon: Icons.star_rounded,
                                  label: artisan.rating.toStringAsFixed(1),
                                  backgroundColor:
                                      AppColors.saffronGold.withAlpha(45),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              artisan.craftSpecialty,
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              artisan.bio,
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
        ],
      ),
    );
  }
}
