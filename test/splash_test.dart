import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/screens/splash/splash_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('splash screen shows brand and auto navigates',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/splash',
        onGenerateRoute: (RouteSettings settings) {
          return MaterialPageRoute<dynamic>(
            builder: (_) => settings.name == '/splash'
                ? const SplashScreen()
                : const Scaffold(body: Text('Home Destination')),
            settings: settings,
          );
        },
      ),
    );

    expect(find.text('Cashora'), findsOneWidget);
    expect(find.text('Your Safety, Our Priority.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Home Destination'), findsOneWidget);
  });
}
