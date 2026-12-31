import 'package:flutter/material.dart';

import '../core/services/auth_service.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/registration_screen.dart';
import '../features/shell/app_shell.dart';
import '../features/splash/splash_screen.dart';
import 'app_sections.dart';

/// Centralized named route definitions for Weavora sections.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String dashboard = '/dashboard';
  static const String discover = '/discover';
  static const String artisans = '/artisans';
  static const String culture = '/culture';
  static const String studio = '/studio';
  static const String profile = '/profile';
  static const String register = '/register';
  static const String login = '/login';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required bool isDarkMode,
    required VoidCallback onToggleTheme,
  }) {
    if (settings.name == splash) {
      return MaterialPageRoute<void>(
        builder: (_) => const SplashScreen(),
        settings: settings,
      );
    }
    if (settings.name == login) {
      final authService = AuthService();
      return MaterialPageRoute<void>(
        builder: (context) => LoginScreen(
          authService: authService,
          onAuthenticated: (_) {},
          onNavigateToRegister: () {
            Navigator.of(context).pushNamed(register);
          },
        ),
        settings: settings,
      );
    }
    if (settings.name == register) {
      return MaterialPageRoute<void>(
        builder: (_) => RegistrationScreen(onRegistered: (_, __) {}),
        settings: settings,
      );
    }

    final initialTab = WeavoraSection.values
        .where((s) => s.routeName == settings.name)
        .map((s) => s.tabIndex)
        .firstOrNull ??
        0;

    return MaterialPageRoute<void>(
      builder: (_) => AppShell(
        initialTabIndex: initialTab,
        isDarkMode: isDarkMode,
        onToggleTheme: onToggleTheme,
      ),
      settings: settings,
    );
  }
}
