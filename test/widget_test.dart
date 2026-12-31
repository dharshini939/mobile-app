import 'package:flutter_test/flutter_test.dart';
import 'package:weavora/app/app.dart';
import 'package:weavora/core/constants/app_constants.dart';

void main() {
  testWidgets('WeavoraApp displays splash then 4-tab navigation shell',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WeavoraApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Artisans'), findsOneWidget);
    expect(find.text('Weave Studio'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
