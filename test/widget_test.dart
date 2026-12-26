import 'package:cashora/app.dart';
import 'package:cashora/core/state/app_settings.dart';
import 'package:cashora/core/storage/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'onboarding_completed': true,
    });
    await StorageService.instance.init();
  });

  testWidgets('Cashora foundation renders app name and educational notice',
      (WidgetTester tester) async {
    final AppSettings settings = AppSettings()..load();
    await tester.pumpWidget(CashoraApp(settings: settings));
    await tester.pumpAndSettle();

    expect(find.text('Your Safety, Our Priority.'), findsOneWidget);
    expect(find.text('Your ATM Safety Score'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('educational application'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('educational application'), findsOneWidget);
  });

  test('StorageService persists and reads values', () async {
    await StorageService.instance.setString('test_key', 'value');
    expect(StorageService.instance.getString('test_key'), 'value');
    await StorageService.instance.setJson('test_json', <String, dynamic>{'a': 1});
    expect(StorageService.instance.getJson('test_json')['a'], 1);
  });
}
