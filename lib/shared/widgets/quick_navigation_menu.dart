import 'package:flutter/material.dart';

import '../../app/app_sections.dart';
import '../../core/constants/app_constants.dart';

/// Opens a clean modal Quick Navigation Menu listing all Weavora sections
/// and craft collections for single-tap jumping from anywhere in the app.
Future<void> showQuickNavigationMenu({
  required BuildContext context,
  required int currentIndex,
  bool isSignedIn = false,
  required ValueChanged<int> onSelectSection,
  required ValueChanged<String> onSelectCategory,
  VoidCallback? onOpenLogin,
  VoidCallback? onOpenRegistration,
  VoidCallback? onLogout,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final colorScheme = Theme.of(sheetContext).colorScheme;
      final textTheme = Theme.of(sheetContext).textTheme;

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            0,
            AppSpacing.md,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Quick Navigation',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Jump to any Weavora section or craft category',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ...WeavoraSection.values.map((section) {
                final isSelected = section.tabIndex == currentIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: ListTile(
                    selected: isSelected,
                    selectedTileColor: colorScheme.primaryContainer.withAlpha(130),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    leading: Icon(
                      isSelected ? section.selectedIcon : section.icon,
                      color: isSelected
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                    ),
                    title: Text(
                      section.label,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(section.subtitle),
                    trailing: Icon(
                      isSelected
                          ? Icons.check_circle_rounded
                          : Icons.arrow_forward_ios_rounded,
                      size: isSelected ? 20 : 14,
                      color: isSelected
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                    ),
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      onSelectSection(section.tabIndex);
                    },
                  ),
                );
              }),
              const SizedBox(height: AppSpacing.sm),
              if (!isSignedIn && onOpenLogin != null)
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  leading: Icon(Icons.login_rounded, color: colorScheme.primary),
                  title: const Text(
                    'Sign In to Weavora',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Access your saved handloom collection'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onOpenLogin();
                  },
                ),
              if (!isSignedIn && onOpenRegistration != null) ...[
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  leading: Icon(
                    Icons.person_add_alt_1_outlined,
                    color: colorScheme.primary,
                  ),
                  title: const Text(
                    'Register / Create Account',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Join Weavora as Collector, Artisan, or Designer'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onOpenRegistration();
                  },
                ),
                const SizedBox(height: AppSpacing.xs),
              ],
              if (isSignedIn && onLogout != null)
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  leading: Icon(Icons.logout_rounded, color: colorScheme.primary),
                  title: const Text(
                    'Sign Out',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onLogout();
                  },
                ),
              Text(
                'Jump to Craft Category',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: AppConstants.craftCategories
                    .map(
                      (category) => ActionChip(
                        label: Text(category),
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          onSelectCategory(category);
                        },
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      );
    },
  );
}
