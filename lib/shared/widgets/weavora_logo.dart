import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Displays the custom Weavora brand emblem (`splash_logo.png`) or compact
/// woven W app icon (`app_icon.png`) inside a framed rounded container.
class WeavoraLogo extends StatelessWidget {
  const WeavoraLogo({
    super.key,
    this.size = 88,
    this.borderRadius = 22,
    this.useAppIcon = false,
    this.showBorder = true,
  });

  final double size;
  final double borderRadius;
  final bool useAppIcon;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final assetPath = useAppIcon
        ? 'assets/icons/app_icon.png'
        : 'assets/images/splash_logo.png';

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.midnightIndigo,
        borderRadius: BorderRadius.circular(borderRadius),
        border: showBorder
            ? Border.all(
                color: AppColors.saffronGold.withAlpha(140),
                width: 1.5,
              )
            : null,
        boxShadow: showBorder
            ? [
                BoxShadow(
                  color: AppColors.saffronGold.withAlpha(55),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        assetPath,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Icon(
          Icons.grid_4x4_rounded,
          size: size * 0.52,
          color: AppColors.saffronGold,
        ),
      ),
    );
  }
}
