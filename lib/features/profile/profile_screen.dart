import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/textile_product.dart';
import '../../data/models/weave_pattern.dart';
import '../../data/repositories/mock_weavora_repository.dart';
import '../../shared/widgets/section_header.dart';
import '../../shared/widgets/weave_pattern_painter.dart';

/// Collector & Studio Profile displaying saved weaves, blueprints,
/// craft impact metrics, and theme preference.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.session,
    required this.remainingSessionTime,
    required this.savedProductIds,
    required this.savedBlueprints,
    required this.onRemoveSaved,
    required this.onOpenLogin,
    required this.onOpenRegistration,
    required this.onOpenEditProfile,
    required this.onRefreshSession,
    required this.onLogout,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenMenu,
    required this.onOpenQuickMenu,
  });

  final AuthSession? session;
  final Duration remainingSessionTime;
  final Set<String> savedProductIds;
  final List<WeavePattern> savedBlueprints;
  final ValueChanged<String> onRemoveSaved;
  final VoidCallback onOpenLogin;
  final VoidCallback onOpenRegistration;
  final VoidCallback onOpenEditProfile;
  final VoidCallback onRefreshSession;
  final VoidCallback onLogout;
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
                        session?.profile.fullName ?? 'Weavora Collector',
                        style: textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        session != null
                            ? '${session!.profile.role} • ${session!.profile.email}'
                            : 'Sign in or register to sync your collection',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.rawLinen.withAlpha(220),
                        ),
                      ),
                      if (session != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${session!.rememberMe ? '7-day' : '8-hour'} secure session • ${session!.profile.preferredCraft}',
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
          if (session == null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Member Access',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sign in securely or create a new Weavora account.',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: onOpenLogin,
                            icon: const Icon(Icons.login_rounded),
                            label: const Text('Sign In'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: onOpenRegistration,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppRadii.md),
                              ),
                            ),
                            icon: const Icon(Icons.person_add_alt_1_outlined),
                            label: const Text('Register'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: colorScheme.secondaryContainer,
                          child: Icon(
                            Icons.verified_user_outlined,
                            color: colorScheme.secondary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm + 4),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Signed in as ${session!.profile.fullName}',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '${session!.profile.email} • ${session!.profile.phone}',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Session: ${session!.rememberMe ? '7-Day Extended' : '8-Hour Standard'} • ${_formatRemaining(remainingSessionTime)} left',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: onOpenEditProfile,
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            label: const Text('Edit Details'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: onRefreshSession,
                            icon: const Icon(Icons.refresh_rounded, size: 18),
                            label: const Text('Extend'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: onLogout,
                        icon: const Icon(Icons.logout_rounded, size: 18),
                        label: const Text('Sign Out'),
                      ),
                    ),
                  ],
                ),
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
  String _formatRemaining(Duration duration) {
    if (duration.inDays >= 1) {
      final hours = duration.inHours.remainder(24);
      return '${duration.inDays}d ${hours}h';
    }
    final hours = duration.inHours;
    final mins = duration.inMinutes.remainder(60);
    return '${hours}h ${mins}m';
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
