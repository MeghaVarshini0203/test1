import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/screens/shell/main_shell.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('bottom navigation switches all five sections',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: MainShell()));
    await tester.pumpAndSettle();

    expect(find.text('Your ATM Safety Score'), findsOneWidget);

    await tester.tap(find.text('Discover'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Topics'), findsOneWidget);

    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    expect(find.text('Learn Step by Step'), findsOneWidget);

    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    expect(find.text('Choose an Activity'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Privacy First'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Your ATM Safety Score'), findsOneWidget);
  });
}
