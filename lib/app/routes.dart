import 'package:flutter/material.dart';

import '../features/shell/app_shell.dart';
import '../features/splash/splash_screen.dart';

/// Centralized named route definitions for Weavora.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required bool isDarkMode,
    required VoidCallback onToggleTheme,
  }) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case home:
      default:
        return MaterialPageRoute<void>(
          builder: (_) => AppShell(
            isDarkMode: isDarkMode,
            onToggleTheme: onToggleTheme,
          ),
          settings: settings,
        );
    }
  }
}
