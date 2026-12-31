import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/core/constants/app_constants.dart';
import 'package:weavora/shared/widgets/weavora_logo.dart';

void main() {
  testWidgets('WeavoraApp displays splash, Home page, and 5-tab navigation',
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
    expect(find.text('Why Weavora'), findsOneWidget);
    expect(find.text('Explore Handloom'), findsOneWidget);

    // Verify 5-tab navigation bar.
    final navBar = find.byType(NavigationBar);
    expect(find.descendant(of: navBar, matching: find.text('Home')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Discover')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Artisans')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Studio')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Profile')), findsOneWidget);

    // Navigate from Home to Discover.
    await tester.tap(find.text('Explore Handloom'));
    await tester.pumpAndSettle();
    expect(find.text('Handwoven Creations'), findsOneWidget);

    // Switch to Studio tab.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Studio')));
    await tester.pumpAndSettle();
    expect(find.text('Save Weave Blueprint'), findsOneWidget);

    // Switch to Artisans tab.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Artisans')));
    await tester.pumpAndSettle();
    expect(find.text('Master Weaver Collectives'), findsOneWidget);

    // Switch to Profile tab and verify theme toggle.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Dark Indigo Theme'), findsOneWidget);
  });
}
