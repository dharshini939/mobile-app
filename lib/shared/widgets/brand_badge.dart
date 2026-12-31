import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

/// Shared brand pill displaying the Weavora loom emblem and wordmark.
class BrandBadge extends StatelessWidget {
  const BrandBadge({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 14,
        vertical: compact ? 5 : 7,
      ),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(
          color: colorScheme.primary.withAlpha(45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.grid_4x4_rounded,
              size: compact ? 12 : 14,
              color: colorScheme.onPrimary,
            ),
          ),
          const SizedBox(width: AppSpacing.xs + 2),
          Text(
            AppConstants.appName,
            style: TextStyle(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
              fontSize: compact ? 12 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
