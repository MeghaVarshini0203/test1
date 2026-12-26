import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/screens/checklist/checklist_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('checklist ticks persist and reset works',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: ChecklistScreen()));
    await tester.scrollUntilVisible(
      find.text('Choose a well-lit, busy ATM'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Choose a well-lit, busy ATM'));
    await tester.pumpAndSettle();

    final Map<String, dynamic> stored =
        StorageService.instance.getJson('progress_checklist_states');
    expect((stored['before_atm'] as List<dynamic>).first, isTrue);
    expect(
      (stored['before_atm'] as List<dynamic>).where((e) => e == true).length,
      1,
    );

    await tester.ensureVisible(find.text('Reset'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    final Map<String, dynamic> afterReset =
        StorageService.instance.getJson('progress_checklist_states');
    expect((afterReset['before_atm'] as List<dynamic>).first, isFalse);
  });
}
