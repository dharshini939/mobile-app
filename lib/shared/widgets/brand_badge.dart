import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import 'weavora_logo.dart';

/// Shared brand pill displaying the Weavora icon mark and wordmark.
class BrandBadge extends StatelessWidget {
  const BrandBadge({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 4 : 6,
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
          WeavoraLogo(
            size: compact ? 18 : 22,
            borderRadius: 999,
            useAppIcon: true,
            showBorder: false,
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
