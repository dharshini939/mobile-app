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
      primary: AppColors.terracottaLight,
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
      surfaceContainer: AppColors.darkElevated,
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
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.secondary,
        labelStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: TextStyle(
          color: colorScheme.onSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
    );
  }
}
