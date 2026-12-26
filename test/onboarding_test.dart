import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/screens/onboarding/onboarding_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('onboarding shows three pages and stores completion',
      (WidgetTester tester) async {
    String? destination;
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/onboarding',
        onGenerateRoute: (RouteSettings settings) {
          if (settings.name == '/onboarding') {
            return MaterialPageRoute<dynamic>(
              builder: (_) => const OnboardingScreen(),
              settings: settings,
            );
          }
          destination = settings.name;
          return MaterialPageRoute<dynamic>(
            builder: (_) => const Scaffold(body: Text('After Onboarding')),
          );
        },
      ),
    );

    expect(find.text('ATM Safety Awareness'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('ATM Fraud Prevention'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Customer Rights and Protection'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(destination, '/main');
    expect(StorageService.instance.getBool('onboarding_completed'), isTrue);
  });

  testWidgets('skip completes onboarding', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/onboarding',
        onGenerateRoute: (RouteSettings settings) => MaterialPageRoute<dynamic>(
          builder: (_) => settings.name == '/onboarding'
              ? const OnboardingScreen()
              : const Scaffold(body: Text('After Onboarding')),
          settings: settings,
        ),
      ),
    );
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(StorageService.instance.getBool('onboarding_completed'), isTrue);
  });
}
