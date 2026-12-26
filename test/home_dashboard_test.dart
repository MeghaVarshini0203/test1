import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/screens/home/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  void configurePhone(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('quick action cards navigate', (WidgetTester tester) async {
    configurePhone(tester);
    String? route;
    await tester.pumpWidget(
      MaterialApp(
        home: const HomeScreen(),
        onGenerateRoute: (RouteSettings settings) {
          route = settings.name;
          return MaterialPageRoute<dynamic>(
            builder: (_) => const Scaffold(body: Text('Destination')),
          );
        },
      ),
    );

    expect(find.text('Quick Actions'), findsOneWidget);
    await tester.tap(find.text('Safety Guides'));
    await tester.pumpAndSettle();
    expect(route, '/guides');
  });

  testWidgets('daily tip and important alerts work', (WidgetTester tester) async {
    configurePhone(tester);
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.scrollUntilVisible(
      find.text('Today’s Tip'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Today’s Tip'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Small precautions'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Never share your PIN or OTP'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Never share your PIN or OTP'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}
