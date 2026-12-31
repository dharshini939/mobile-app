import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import 'app_colors.dart';

/// Central Material 3 theme definitions for Weavora.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.terracotta,
      onPrimary: AppColors.warmIvory,
      primaryContainer: Color(0xFFF6DDD4),
      onPrimaryContainer: AppColors.loomCharcoal,
      secondary: AppColors.deepIndigo,
      onSecondary: AppColors.warmIvory,
      secondaryContainer: Color(0xFFDCE4EF),
      onSecondaryContainer: AppColors.deepIndigo,
      tertiary: AppColors.saffronGold,
      onTertiary: AppColors.loomCharcoal,
      error: AppColors.error,
      onError: AppColors.warmIvory,
      surface: AppColors.warmIvory,
      onSurface: AppColors.loomCharcoal,
      onSurfaceVariant: AppColors.mutedTaupe,
      outline: AppColors.softClay,
      outlineVariant: Color(0xFFEDE4D7),
      surfaceContainerLowest: AppColors.warmIvory,
      surfaceContainerLow: AppColors.rawLinen,
      surfaceContainer: AppColors.wovenSand,
      surfaceContainerHigh: Color(0xFFE9DFD0),
      surfaceContainerHighest: AppColors.softClay,
    );

    return _buildTheme(colorScheme, AppColors.rawLinen);
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFE07A5B),
      onPrimary: AppColors.nightIndigo,
      primaryContainer: Color(0xFF5A2B1D),
      onPrimaryContainer: AppColors.rawLinen,
      secondary: Color(0xFF8BA9D0),
      onSecondary: AppColors.nightIndigo,
      secondaryContainer: Color(0xFF283A52),
      onSecondaryContainer: AppColors.rawLinen,
      tertiary: AppColors.saffronGold,
      onTertiary: AppColors.nightIndigo,
      error: Color(0xFFE5736B),
      onError: AppColors.nightIndigo,
      surface: AppColors.darkSlate,
      onSurface: AppColors.rawLinen,
      onSurfaceVariant: Color(0xFFB8B0A6),
      outline: AppColors.darkBorder,
      outlineVariant: Color(0xFF262F3D),
      surfaceContainerLowest: AppColors.nightIndigo,
      surfaceContainerLow: AppColors.darkSlate,
      surfaceContainer: Color(0xFF242C3A),
      surfaceContainerHigh: Color(0xFF2D3647),
      surfaceContainerHighest: AppColors.darkBorder,
    );

    return _buildTheme(colorScheme, AppColors.nightIndigo);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme, Color scaffoldBg) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
