import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/weave_pattern.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../data/repositories/weavora_api_repository.dart';
import '../../shared/widgets/brand_badge.dart';
import '../../shared/widgets/craft_stat_pill.dart';
import '../../shared/widgets/responsive_layout.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';

/// Executive Dashboard summarizing key Weavora craft, artisan, studio,
/// and collector session metrics in one glance.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    this.session,
    required this.savedProductIds,
    required this.savedBlueprints,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
    required this.onOpenDiscover,
    required this.onOpenArtisans,
    required this.onOpenStudio,
    required this.onOpenProfile,
  });

  final AuthSession? session;
  final Set<String> savedProductIds;
  final List<WeavePattern> savedBlueprints;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;
  final VoidCallback onOpenDiscover;
  final VoidCallback onOpenArtisans;
  final VoidCallback onOpenStudio;
  final VoidCallback onOpenProfile;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final WeavoraApiRepository _apiRepository = WeavoraApiRepository();
  bool _isSyncing = false;
  String _apiStatusLabel = 'Local Cache Active';

  Future<void> _syncWithApi() async {
    setState(() => _isSyncing = true);
    final healthy = await _apiRepository.checkHealth();
    final productsResponse = await _apiRepository.fetchProducts();
    if (!mounted) return;
    setState(() {
      _isSyncing = false;
      _apiStatusLabel = healthy
          ? 'Connected • ${productsResponse.data.length} items synced'
          : 'Offline Cache • ${productsResponse.data.length} items ready';
    });
  }

  @override
  Widget build(BuildContext context) {
    const repository = MockWeavoraRepository();
    final products = repository.getProducts();
    final artisans = repository.getArtisans();
    final patterns = repository.getPatterns();

    final totalLooms = artisans.fold<int>(0, (sum, a) => sum + a.activeLooms);
    final totalCraftHours = products.fold<int>(0, (sum, p) => sum + p.loomHours);
    final avgRating = artisans.isEmpty
        ? 0.0
        : artisans.fold<double>(0, (sum, a) => sum + a.rating) /
            artisans.length;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Category distribution for the craft breakdown bars.
    final categoryCounts = <String, int>{};
    for (final product in products) {
      categoryCounts[product.category] =
          (categoryCounts[product.category] ?? 0) + 1;
    }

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
                colors: [AppColors.midnightIndigo, AppColors.deepIndigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppRadii.lg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CraftStatPill(
                      icon: Icons.dashboard_rounded,
                      label: 'Weavora Overview',
                      backgroundColor: AppColors.saffronGold,
                      foregroundColor: AppColors.loomCharcoal,
                    ),
                    CraftStatPill(
                      icon: widget.session != null
                          ? Icons.verified_user_outlined
                          : Icons.person_outline,
                      label: widget.session != null
                          ? widget.session!.profile.role
                          : 'Guest Mode',
                      backgroundColor: Colors.white.withAlpha(32),
                      foregroundColor: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  widget.session != null
                      ? 'Welcome back, ${widget.session!.profile.fullName}'
                      : 'Handloom & Studio Dashboard',
                  style: textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Live snapshot of verified weaver clusters, handwoven catalog, and your studio activity.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rawLinen.withAlpha(220),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(
            title: 'Key App Metrics',
            subtitle: 'Real-time handloom ecosystem summary',
          ),
          const SizedBox(height: AppSpacing.sm),
          GridView.count(
            crossAxisCount: ResponsiveLayout.gridColumns(
              context,
              compact: 2,
              tablet: 4,
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: AppSpacing.sm,
            crossAxisSpacing: AppSpacing.sm,
            childAspectRatio: ResponsiveLayout.isCompact(context) ? 1.25 : 1.45,
            children: [
              _DashboardKpiCard(
                icon: Icons.checkroom_outlined,
                label: 'Handloom Pieces',
                value: '${products.length}',
                accent: AppColors.terracotta,
                onTap: widget.onOpenDiscover,
              ),
              _DashboardKpiCard(
                icon: Icons.groups_outlined,
                label: 'Active Looms',
                value: '$totalLooms',
                accent: AppColors.deepIndigo,
                onTap: widget.onOpenArtisans,
              ),
              _DashboardKpiCard(
                icon: Icons.schedule_rounded,
                label: 'Craft Hours',
                value: '$totalCraftHours hrs',
                accent: AppColors.saffronGold,
                onTap: widget.onOpenDiscover,
              ),
              _DashboardKpiCard(
                icon: Icons.star_rounded,
                label: 'Avg Guild Rating',
                value: '${avgRating.toStringAsFixed(1)} ★',
                accent: AppColors.sageLeaf,
                onTap: widget.onOpenArtisans,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Your Activity',
            subtitle: 'Saved creations & custom weave blueprints',
            actionLabel: 'Open Profile',
            onActionTap: widget.onOpenProfile,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.primaryContainer,
                      child: Icon(
                        Icons.favorite_outline,
                        color: colorScheme.primary,
                      ),
                    ),
                    title: Text(
                      '${widget.savedProductIds.length}',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    subtitle: const Text('Saved Pieces'),
                    onTap: widget.onOpenProfile,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.secondaryContainer,
                      child: Icon(
                        Icons.grid_on,
                        color: colorScheme.secondary,
                      ),
                    ),
                    title: Text(
                      '${widget.savedBlueprints.length + patterns.length}',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    subtitle: const Text('Studio Drafts'),
                    onTap: widget.onOpenStudio,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.secondaryContainer,
                child: Icon(Icons.cloud_sync_outlined, color: colorScheme.secondary),
              ),
              title: const Text(
                'API & Sync Status',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(_apiStatusLabel),
              trailing: TextButton(
                onPressed: _isSyncing ? null : _syncWithApi,
                child: Text(_isSyncing ? 'Syncing...' : 'Sync Now'),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Craft Catalog Breakdown',
            subtitle: 'Distribution across handloom traditions',
            actionLabel: 'Explore',
            onActionTap: widget.onOpenDiscover,
          ),
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: categoryCounts.entries.map((entry) {
                  final ratio = products.isEmpty
                      ? 0.0
                      : entry.value / products.length;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              entry.key,
                              style: textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${entry.value} items',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                          child: LinearProgressIndicator(
                            value: ratio,
                            minHeight: 7,
                            backgroundColor: colorScheme.surfaceContainer,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Top Featured Loom',
            subtitle: 'Highest craft-hour heirloom in catalog',
            actionLabel: 'Studio',
            onActionTap: widget.onOpenStudio,
          ),
          const SizedBox(height: AppSpacing.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WeaveArtworkBox(
                  structure: products.first.weaveStructure,
                  palette: products.first.palette,
                  height: 96,
                  density: 12,
                  borderRadius: 0,
                ),
                ListTile(
                  title: Text(
                    products.first.title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${products.first.artisanName} • ${AppFormatters.formatLoomHours(products.first.loomHours)}',
                  ),
                  trailing: Text(
                    AppFormatters.formatInr(products.first.priceInr),
                    style: textTheme.titleSmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  onTap: widget.onOpenDiscover,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardKpiCard extends StatelessWidget {
  const _DashboardKpiCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accent.withAlpha(32),
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                ),
                child: Icon(icon, size: 18, color: accent),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
