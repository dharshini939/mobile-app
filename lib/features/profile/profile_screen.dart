import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/textile_product.dart';
import '../../data/models/user_profile.dart';
import '../../data/models/weave_pattern.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';

/// Collector & Studio Profile displaying saved weaves, blueprints,
/// craft impact metrics, and theme preference.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.registeredUser,
    required this.savedProductIds,
    required this.savedBlueprints,
    required this.onRemoveSaved,
    required this.onOpenRegistration,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
  });

  final UserProfile? registeredUser;
  final Set<String> savedProductIds;
  final List<WeavePattern> savedBlueprints;
  final ValueChanged<String> onRemoveSaved;
  final VoidCallback onOpenRegistration;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenQuickMenu;

  @override
  Widget build(BuildContext context) {
    const repository = MockWeavoraRepository();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final savedProducts = repository
        .getProducts()
        .where((p) => savedProductIds.contains(p.id))
        .toList();

    final supportedLoomHours = savedProducts.fold<int>(
      48,
      (sum, item) => sum + item.loomHours,
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Navigation Menu',
          onPressed: onOpenMenu,
          icon: const Icon(Icons.menu_rounded),
        ),
        title: const Text('Studio Profile'),
        actions: [
          IconButton(
            tooltip: 'Quick Navigation',
            onPressed: onOpenQuickMenu,
            icon: const Icon(Icons.apps_rounded),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Container(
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
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.warmIvory,
                  child: Icon(
                    Icons.person_outline,
                    size: 30,
                    color: AppColors.terracotta,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        registeredUser?.fullName ?? 'Weavora Collector',
                        style: textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        registeredUser != null
                            ? '${registeredUser!.role} • ${registeredUser!.email}'
                            : 'Supporting regional handloom craft',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.rawLinen.withAlpha(220),
                        ),
                      ),
                      if (registeredUser != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Craft focus: ${registeredUser!.preferredCraft}',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.saffronGold,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(
                  registeredUser == null
                      ? Icons.person_add_alt_1_outlined
                      : Icons.manage_accounts_outlined,
                  color: colorScheme.primary,
                ),
              ),
              title: Text(
                registeredUser == null
                    ? 'Create Weavora Account'
                    : 'Update Member Details',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                registeredUser == null
                    ? 'Register as a Collector, Artisan, or Designer'
                    : 'Signed in as ${registeredUser!.fullName} (${registeredUser!.phone})',
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
              onTap: onOpenRegistration,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'Saved Pieces',
                  value: '${savedProducts.length}',
                  icon: Icons.favorite_outline,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _MetricTile(
                  label: 'Blueprints',
                  value: '${savedBlueprints.length}',
                  icon: Icons.grid_on,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _MetricTile(
                  label: 'Loom Hours',
                  value: '$supportedLoomHours h',
                  icon: Icons.schedule,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: SwitchListTile(
              secondary: Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: colorScheme.primary,
              ),
              title: const Text(
                'Dark Indigo Theme',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Switch between Raw Linen and Night Indigo'),
              value: isDarkMode,
              onChanged: (_) => onToggleTheme(),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Saved Creations',
            subtitle: savedProducts.isEmpty
                ? 'Tap the heart icon on any textile to save it here'
                : '${savedProducts.length} handwoven pieces',
          ),
          const SizedBox(height: AppSpacing.sm),
          if (savedProducts.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.md),
                child: Text(
                  'Your saved collection is empty. Explore the Discover tab to bookmark handloom sarees, ikats, and shawls.',
                ),
              ),
            )
          else
            ...savedProducts.map(
              (TextileProduct product) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Card(
                  child: ListTile(
                    leading: SizedBox(
                      width: 48,
                      height: 48,
                      child: WeaveArtworkBox(
                        structure: product.weaveStructure,
                        palette: product.palette,
                        height: 48,
                        density: 8,
                        borderRadius: 10,
                      ),
                    ),
                    title: Text(
                      product.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${product.artisanName} • ${AppFormatters.formatInr(product.priceInr)}',
                    ),
                    trailing: IconButton(
                      tooltip: 'Remove',
                      onPressed: () => onRemoveSaved(product.id),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ),
                ),
              ),
            ),
          if (savedBlueprints.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'Saved Studio Blueprints',
              subtitle: '${savedBlueprints.length} custom loom drafts',
            ),
            const SizedBox(height: AppSpacing.sm),
            ...savedBlueprints.map(
              (pattern) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Card(
                  child: ListTile(
                    leading: SizedBox(
                      width: 44,
                      height: 44,
                      child: WeaveArtworkBox(
                        structure: pattern.structure,
                        palette: pattern.palette,
                        height: 44,
                        density: 8,
                        borderRadius: 10,
                      ),
                    ),
                    title: Text(
                      pattern.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      'Warp ${pattern.warpCount} / Weft ${pattern.weftCount}',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: colorScheme.primary),
            const SizedBox(height: AppSpacing.xs),
            Text(
              value,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
