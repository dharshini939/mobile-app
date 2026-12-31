import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/core/constants/app_constants.dart';
import 'package:weavora/shared/widgets/weavora_logo.dart';
import 'package:weavora/shared/widgets/weavora_navigation_drawer.dart';

void main() {
  testWidgets(
      'WeavoraApp displays splash, Home page, Drawer, Quick Menu, and 5 tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WeavoraApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);
    expect(find.byType(WeavoraLogo), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    // Verify Home introduction page is shown first.
    expect(
      find.text('Where Heritage Looms Meet Modern Design'),
      findsOneWidget,
    );

    // Open global Navigation Drawer from Home AppBar.
    await tester.tap(find.byTooltip('Navigation Menu').first);
    await tester.pumpAndSettle();
    expect(find.byType(WeavoraNavigationDrawer), findsOneWidget);
    expect(find.text('APP SECTIONS'), findsOneWidget);
    expect(find.text('CRAFT COLLECTIONS'), findsOneWidget);

    // Navigate to Artisans via Drawer.
    final drawer = find.byType(WeavoraNavigationDrawer);
    await tester.tap(find.descendant(of: drawer, matching: find.text('Artisans')));
    await tester.pumpAndSettle();
    expect(find.text('Master Weaver Collectives'), findsOneWidget);

    // Open Quick Navigation Menu and jump to Studio.
    await tester.tap(find.byTooltip('Quick Navigation').at(2));
    await tester.pumpAndSettle();
    expect(find.text('Quick Navigation'), findsOneWidget);
    await tester.tap(find.text('Design warp, weft & dye motifs'));
    await tester.pumpAndSettle();
    expect(find.text('Save Weave Blueprint'), findsOneWidget);

    // Switch via bottom NavigationBar to Discover and Profile.
    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Discover')));
    await tester.pumpAndSettle();
    expect(find.text('Handwoven Creations'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Dark Indigo Theme'), findsOneWidget);
  });
}
