import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/core/constants/app_constants.dart';

void main() {
  testWidgets('WeavoraApp renders splash, Discover feed, and interactive tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WeavoraApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    // Verify 4-tab navigation shell and Discover content.
    final navBar = find.byType(NavigationBar);
    expect(
      find.descendant(of: navBar, matching: find.text('Discover')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navBar, matching: find.text('Artisans')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navBar, matching: find.text('Weave Studio')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navBar, matching: find.text('Profile')),
      findsOneWidget,
    );
    expect(find.text('Handwoven Creations'), findsOneWidget);

    // Switch to Weave Studio tab.
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('Weave Studio')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Save Weave Blueprint'), findsOneWidget);

    // Switch to Artisans tab.
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('Artisans')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Master Weaver Collectives'), findsOneWidget);

    // Switch to Profile tab and verify theme toggle.
    await tester.tap(
      find.descendant(of: navBar, matching: find.text('Profile')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Dark Indigo Theme'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsOneWidget);
  });
}
