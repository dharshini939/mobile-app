import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/app/routes.dart';
import 'package:weavora/core/constants/app_constants.dart';
import 'package:weavora/shared/widgets/quick_navigation_menu.dart';
import 'package:weavora/shared/widgets/weavora_navigation_drawer.dart';

void main() {
  test('AppRoutes generates routes for all named paths', () {
    for (final path in <String>[
      AppRoutes.splash,
      AppRoutes.home,
      AppRoutes.dashboard,
      AppRoutes.discover,
      AppRoutes.artisans,
      AppRoutes.culture,
      AppRoutes.studio,
      AppRoutes.profile,
      AppRoutes.login,
      AppRoutes.register,
    ]) {
      final route = AppRoutes.onGenerateRoute(
        RouteSettings(name: path),
        isDarkMode: false,
        onToggleTheme: () {},
      );
      expect(route, isA<MaterialPageRoute<void>>());
    }
  });

  testWidgets('Tests all buttons, forms, links, and features across Weavora',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WeavoraApp());
    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    // 1. Home page CTA buttons & theme toggle.
    expect(find.text('Explore Handloom'), findsOneWidget);
    await tester.tap(find.byTooltip('Dark Theme').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Light Theme').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore Handloom'));
    await tester.pumpAndSettle();
    expect(find.text('Handwoven Creations'), findsOneWidget);

    // 2. Discover search, category chips, and ProductDetailScreen button.
    await tester.tap(find.text('Ikat & Patola').first);
    await tester.pumpAndSettle();
    expect(find.text('Pochampally Double Ikat'), findsWidgets);

    await tester.tap(find.text('Pochampally Double Ikat').first);
    await tester.pumpAndSettle();
    expect(find.text('Request Custom Weave'), findsOneWidget);
    await tester.tap(find.text('Request Custom Weave'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 3. Quick Navigation Menu -> Artisans & Guild sheet button.
    await tester.tap(find.byTooltip('Quick Navigation').first);
    await tester.pumpAndSettle();
    expect(find.text('Quick Navigation'), findsOneWidget);
    await tester.tap(find.text('Verified weaver clusters & guilds'));
    await tester.pumpAndSettle();
    expect(find.text('Master Weaver Collectives'), findsOneWidget);

    await tester.tap(find.text('Meenakshi Loom Collective'));
    await tester.pumpAndSettle();
    expect(find.text('Connect with Guild'), findsOneWidget);
    await tester.tap(find.text('Connect with Guild'));
    await tester.pumpAndSettle();

    // 4. Weave Studio form validation & blueprint saving.
    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Studio')));
    await tester.pumpAndSettle();
    expect(find.text('Save Weave Blueprint'), findsOneWidget);

    await tester.ensureVisible(find.text('Save Weave Blueprint'));
    await tester.tap(find.text('Save Weave Blueprint'));
    await tester.pumpAndSettle();
    expect(find.text('Blueprint Name'), findsOneWidget);

    // Test validation error on short name, then valid submit.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Blueprint Name'),
      'Ab',
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Blueprint name must be at least 3 characters'),
      findsOneWidget,
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Blueprint Name'),
      'Indigo Heritage Draft',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // 5. Dashboard Sync Now button.
    await tester.tap(find.byTooltip('Navigation Menu').first);
    await tester.pumpAndSettle();
    final drawer = find.byType(WeavoraNavigationDrawer);
    await tester.tap(find.descendant(of: drawer, matching: find.text('Dashboard')));
    await tester.pumpAndSettle();
    expect(find.text('API & Sync Status'), findsOneWidget);
    await tester.ensureVisible(find.text('Sync Now'));
    await tester.tap(find.text('Sync Now'));
    await tester.pumpAndSettle();
  });
}
