import 'package:flutter/material.dart';

import '../../app/app_sections.dart';
import '../../core/constants/app_constants.dart';
import 'craft_stat_pill.dart';
import 'weavora_logo.dart';

/// Global Material 3 navigation drawer giving 1-tap access to all Weavora
/// sections, craft categories, and theme settings.
class WeavoraNavigationDrawer extends StatelessWidget {
  const WeavoraNavigationDrawer({
    super.key,
    required this.currentIndex,
    required this.savedCount,
    required this.blueprintsCount,
    required this.isDarkMode,
    this.registeredUserName,
    required this.onSelectSection,
    required this.onSelectCategory,
    required this.onOpenLogin,
    required this.onOpenRegistration,
    required this.onLogout,
    required this.onToggleTheme,
  });

  final int currentIndex;
  final int savedCount;
  final int blueprintsCount;
  final bool isDarkMode;
  final String? registeredUserName;
  final ValueChanged<int> onSelectSection;
  final ValueChanged<String> onSelectCategory;
  final VoidCallback onOpenLogin;
  final VoidCallback onOpenRegistration;
  final VoidCallback onLogout;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return NavigationDrawer(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) {
        Navigator.of(context).pop();
        onSelectSection(index);
      },
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const WeavoraLogo(
                    size: 46,
                    borderRadius: 12,
                    useAppIcon: true,
                  ),
                  const SizedBox(width: AppSpacing.sm + 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          AppConstants.appTagline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  CraftStatPill(
                    icon: Icons.favorite_outline,
                    label: '$savedCount Saved',
                    backgroundColor: colorScheme.primaryContainer,
                    foregroundColor: colorScheme.onPrimaryContainer,
                  ),
                  CraftStatPill(
                    icon: Icons.layers_outlined,
                    label: '$blueprintsCount Drafts',
                    backgroundColor: colorScheme.secondaryContainer,
                    foregroundColor: colorScheme.onSecondaryContainer,
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xs,
          ),
          child: Text(
            'APP SECTIONS',
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
          ),
        ),
        ...WeavoraSection.values.map(
          (section) => NavigationDrawerDestination(
            icon: Icon(section.icon),
            selectedIcon: Icon(section.selectedIcon),
            label: Text(section.label),
          ),
        ),
        const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xs,
          ),
          child: Text(
            'CRAFT COLLECTIONS',
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: AppConstants.craftCategories
                .where((c) => c != 'All Crafts')
                .map(
                  (category) => ActionChip(
                    avatar: const Icon(Icons.auto_awesome, size: 14),
                    label: Text(category),
                    onPressed: () {
                      Navigator.of(context).pop();
                      onSelectCategory(category);
                    },
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
        if (registeredUserName == null) ...[
          ListTile(
            leading: const Icon(Icons.login_rounded),
            title: const Text(
              'Sign In',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
            onTap: () {
              Navigator.of(context).pop();
              onOpenLogin();
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_outlined),
            title: const Text(
              'Register Account',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
            onTap: () {
              Navigator.of(context).pop();
              onOpenRegistration();
            },
          ),
        ] else
          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: Text(
              'Sign Out ($registeredUserName)',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            onTap: () {
              Navigator.of(context).pop();
              onLogout();
            },
          ),
        SwitchListTile(
          secondary: Icon(
            isDarkMode ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
          ),
          title: const Text(
            'Dark Indigo Theme',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          value: isDarkMode,
          onChanged: (_) => onToggleTheme(),
        ),
      ],
    );
  }
}
