import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/core/constants/app_constants.dart';
import 'package:weavora/core/utils/validators.dart';
import 'package:weavora/shared/widgets/weavora_logo.dart';
import 'package:weavora/shared/widgets/weavora_navigation_drawer.dart';

void main() {
  group('AppValidators', () {
    test('validates name, email, phone, and password rules', () {
      expect(AppValidators.validateFullName(''), isNotNull);
      expect(AppValidators.validateFullName('A'), isNotNull);
      expect(AppValidators.validateFullName('Aarav Mehta'), isNull);

      expect(AppValidators.validateEmail('bad-email'), isNotNull);
      expect(AppValidators.validateEmail('aarav@weavora.io'), isNull);

      expect(AppValidators.validatePhone('12345'), isNotNull);
      expect(AppValidators.validatePhone('+91 98765 43210'), isNull);

      expect(AppValidators.validatePassword('weak'), isNotNull);
      expect(AppValidators.validatePassword('lowercase1'), isNotNull);
      expect(AppValidators.validatePassword('Weavora2026'), isNull);

      expect(
        AppValidators.validateConfirmPassword('Mismatch1', 'Weavora2026'),
        isNotNull,
      );
      expect(
        AppValidators.validateConfirmPassword('Weavora2026', 'Weavora2026'),
        isNull,
      );
    });
  });

  testWidgets(
      'WeavoraApp displays Home, navigation menus, and validated Registration',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WeavoraApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.byType(WeavoraLogo), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(
      find.text('Where Heritage Looms Meet Modern Design'),
      findsOneWidget,
    );

    // Open global Navigation Drawer.
    await tester.tap(find.byTooltip('Navigation Menu').first);
    await tester.pumpAndSettle();
    expect(find.byType(WeavoraNavigationDrawer), findsOneWidget);

    // Navigate to Profile via Drawer.
    final drawer = find.byType(WeavoraNavigationDrawer);
    await tester.tap(find.descendant(of: drawer, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Create Weavora Account'), findsOneWidget);

    // Open Registration screen.
    await tester.tap(find.text('Create Weavora Account'));
    await tester.pumpAndSettle();
    expect(find.text('Join the Weavora Guild'), findsOneWidget);

    // Attempt submit with empty fields to trigger validation errors.
    await tester.ensureVisible(find.text('Create Weavora Account'));
    await tester.tap(find.text('Create Weavora Account'));
    await tester.pumpAndSettle();
    expect(find.text('Full name is required'), findsOneWidget);
    expect(find.text('Email address is required'), findsOneWidget);
    expect(find.text('Please accept the terms to continue'), findsOneWidget);

    // Fill valid inputs and accept terms.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Dharshini Weaver',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'dharshini@weavora.io',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '9876543210',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'Weavora2026',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      'Weavora2026',
    );
    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Create Weavora Account'));
    await tester.tap(find.text('Create Weavora Account'));
    await tester.pumpAndSettle();

    // Verify Profile reflects the newly registered member.
    expect(find.text('Dharshini Weaver'), findsOneWidget);
  });
}
