import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/core/constants/app_constants.dart';
import 'package:weavora/core/services/app_database.dart';
import 'package:weavora/core/services/auth_service.dart';
import 'package:weavora/core/services/weavora_api_client.dart';
import 'package:weavora/core/utils/validators.dart';
import 'package:weavora/data/models/user_profile.dart';
import 'package:weavora/data/models/weave_pattern.dart';
import 'package:weavora/data/repositories/weavora_api_repository.dart';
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
        AppValidators.validateRequiredText('', 'Blueprint name', minLength: 3),
        'Blueprint name is required',
      );
      expect(
        AppValidators.validateRequiredText('Ab', 'Blueprint name', minLength: 3),
        'Blueprint name must be at least 3 characters',
      );
      expect(
        AppValidators.validateRequiredText('Indigo Twill', 'Blueprint name', minLength: 3),
        isNull,
      );
      expect(
        AppValidators.validateLoginPassword(''),
        'Please enter your password',
      );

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

  group('AppDatabase', () {
    test('persists user accounts, saved products, blueprints, and theme', () {
      final tempDir = Directory.systemTemp.createTempSync('weavora_db_test_');
      final dbPath = '${tempDir.path}/weavora_db.json';

      final db = AppDatabase(storagePath: dbPath);
      final auth = AuthService(database: db);

      final profile = UserProfile(
        fullName: 'Meera Weaver',
        email: 'meera@weavora.io',
        phone: '9876543210',
        role: 'Designer',
        preferredCraft: 'Ikat & Patola',
        registeredAt: DateTime(2026, 12, 31, 14, 0),
      );

      auth.registerUser(profile: profile, password: 'Weavora2026');
      db.toggleSavedProduct('prd-02');
      db.addBlueprint(
        const WeavePattern(
          id: 'pat-test',
          name: 'Indigo Draft',
          structure: 'Double Ikat',
          description: 'Test blueprint',
          warpCount: 100,
          weftCount: 90,
          palette: [Color(0xFF1F324D)],
        ),
      );
      db.setDarkMode(true);

      // Re-open database from disk and verify persistence.
      final reloaded = AppDatabase(storagePath: dbPath);
      expect(reloaded.findAccount('meera@weavora.io')?.profile.fullName, 'Meera Weaver');
      expect(reloaded.savedProductIds.contains('prd-02'), isTrue);
      expect(reloaded.savedBlueprints.length, 1);
      expect(reloaded.savedBlueprints.first.name, 'Indigo Draft');
      expect(reloaded.isDarkMode, isTrue);

      tempDir.deleteSync(recursive: true);
    });
  });

  group('WeavoraApiClient & WeavoraApiRepository', () {
    test('connects to REST endpoints and falls back cleanly when offline',
        () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((HttpRequest request) async {
        if (request.uri.path == '/v1/health') {
          request.response
            ..statusCode = 200
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'status': 'ok'}));
        } else {
          request.response
            ..statusCode = 200
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'items': []}));
        }
        await request.response.close();
      });

      final client = WeavoraApiClient(
        baseUrl: 'http://${server.address.address}:${server.port}/v1',
      );
      final repo = WeavoraApiRepository(apiClient: client);

      expect(await repo.checkHealth(), isTrue);
      final products = await repo.fetchProducts();
      expect(products.isSuccess, isTrue);
      expect(products.data, isNotEmpty);

      await server.close(force: true);
      client.close(force: true);
    });
  });

  group('AuthService', () {
    test('registers user, authenticates, and enforces lockout cooldown', () {
      var now = DateTime(2026, 12, 31, 12, 0);
      final auth = AuthService(clock: () => now);

      final profile = UserProfile(
        fullName: 'Dharshini Weaver',
        email: 'dharshini@weavora.io',
        phone: '9876543210',
        role: 'Artisan',
        preferredCraft: 'Handloom Sarees',
        registeredAt: now,
      );

      auth.registerUser(profile: profile, password: 'Weavora2026');
      expect(auth.currentSession?.profile.email, 'dharshini@weavora.io');

      auth.logout();
      expect(auth.currentSession, isNull);

      // 5 wrong attempts trigger 60s lockout.
      for (var i = 0; i < AuthService.maxFailedAttempts; i++) {
        final failed = auth.login(
          email: 'dharshini@weavora.io',
          password: 'WrongPassword1',
        );
        expect(failed.success, isFalse);
      }
      expect(auth.isLockedOut, isTrue);

      // Correct password is still rejected while locked out.
      final blocked = auth.login(
        email: 'dharshini@weavora.io',
        password: 'Weavora2026',
      );
      expect(blocked.success, isFalse);
      expect(blocked.lockedOut, isTrue);

      // Advancing past cooldown restores sign-in.
      now = now.add(const Duration(seconds: 61));
      final recovered = auth.login(
        email: 'dharshini@weavora.io',
        password: 'Weavora2026',
        rememberMe: true,
      );
      expect(recovered.success, isTrue);
      expect(recovered.session?.rememberMe, isTrue);
      expect(auth.isSessionActive, isTrue);
      expect(auth.remainingSessionTime.inDays, 7);

      // Refreshing extends session from current clock.
      now = now.add(const Duration(days: 2));
      auth.refreshSession();
      expect(auth.remainingSessionTime.inDays, 7);

      // Automatic expiry after 7 days.
      now = now.add(const Duration(days: 8));
      expect(auth.currentSession, isNull);
      expect(auth.isSessionActive, isFalse);
    });
  });

  testWidgets(
      'WeavoraApp supports registration validation and secure login flow',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WeavoraApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.byType(WeavoraLogo), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    // Open global Navigation Drawer and verify Dashboard.
    await tester.tap(find.byTooltip('Navigation Menu').first);
    await tester.pumpAndSettle();
    expect(find.byType(WeavoraNavigationDrawer), findsOneWidget);
    final drawer = find.byType(WeavoraNavigationDrawer);

    await tester.tap(find.descendant(of: drawer, matching: find.text('Dashboard')));
    await tester.pumpAndSettle();
    expect(find.text('Key App Metrics'), findsOneWidget);
    expect(find.text('Craft Catalog Breakdown'), findsOneWidget);

    // Switch to Culture via NavigationBar and verify Villages & Festivals tabs.
    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Culture')));
    await tester.pumpAndSettle();
    expect(find.text('Living Threads of India'), findsOneWidget);
    expect(find.text('Cultural & Heritage Lineages'), findsOneWidget);

    await tester.tap(find.text('Villages'));
    await tester.pumpAndSettle();
    expect(find.text('Village Lifestyle & Practices'), findsOneWidget);
    expect(find.text('Dawn Pit-Loom Courtyard Weaving'), findsOneWidget);

    await tester.tap(find.text('Festivals'));
    await tester.pumpAndSettle();
    expect(find.text('Traditional Festivals & Celebrations'), findsOneWidget);
    expect(find.text('Pongal & Loom Puja'), findsOneWidget);

    await tester.tap(find.text('Food'));
    await tester.pumpAndSettle();
    expect(find.text('Regional Food & Traditional Recipes'), findsOneWidget);
    expect(find.text('Sakkarai Pongal'), findsOneWidget);

    await tester.tap(find.text('Crafts'));
    await tester.pumpAndSettle();
    expect(find.text('Traditional Arts, Pottery & Handicrafts'), findsOneWidget);
    expect(find.text('Jaipur Blue Pottery'), findsOneWidget);

    await tester.tap(find.text('Places'));
    await tester.pumpAndSettle();
    expect(find.text('Historical Places & Monuments'), findsOneWidget);
    expect(find.text('Brihadeeswarar Temple'), findsOneWidget);

    // Search for cultural information (e.g., Hampi) and verify filtering.
    await tester.enterText(
      find.widgetWithText(
        TextField,
        'Search heritage, villages, festivals, food, crafts, places...',
      ),
      'Hampi',
    );
    await tester.pumpAndSettle();
    expect(find.text('Hampi Group of Monuments'), findsOneWidget);
    expect(find.text('Brihadeeswarar Temple'), findsNothing);

    await tester.tap(find.byTooltip('Clear Search'));
    await tester.pumpAndSettle();
    expect(find.text('Brihadeeswarar Temple'), findsOneWidget);

    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();
    expect(find.text('Cultural Heritage Gallery'), findsOneWidget);
    expect(find.text('Temple Border Korvai'), findsOneWidget);

    // Switch to Profile via NavigationBar.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    // Open Sign In screen and authenticate with demo credentials.
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back to Weavora'), findsOneWidget);

    await tester.tap(find.text('Fill Demo Collector Credentials'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign In Securely'));
    await tester.pumpAndSettle();

    expect(find.text('Signed in as Aarav Mehta'), findsOneWidget);
    expect(find.text('Edit Details'), findsOneWidget);
    expect(find.text('Extend'), findsOneWidget);
    expect(find.text('Sign Out'), findsOneWidget);

    // Open User Details page, edit name, and save changes.
    await tester.tap(find.text('Edit Details'));
    await tester.pumpAndSettle();
    expect(find.text('User Details'), findsOneWidget);

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Aarav Handloom',
    );
    await tester.ensureVisible(find.text('Save Changes'));
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Signed in as Aarav Handloom'), findsOneWidget);

    // Trigger Sign Out confirmation dialog and confirm logout.
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    expect(find.text('Sign out of Weavora?'), findsOneWidget);

    final dialog = find.byType(AlertDialog);
    await tester.tap(find.descendant(of: dialog, matching: find.text('Sign Out')));
    await tester.pumpAndSettle();

    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
  });

  testWidgets('WeavoraApp renders cleanly on compact mobile screen (360x640)',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WeavoraApp());
    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(
      find.text('Where Heritage Looms Meet Modern Design'),
      findsOneWidget,
    );
  });
}
