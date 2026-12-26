import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/screens/problems/problem_solver_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('problem solver switches issues and saves notes',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: ProblemSolverScreen()));
    expect(find.text('Do this first'), findsOneWidget);
    expect(find.textContaining('Do NOT enter your PIN again'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Cash Not Dispensed'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Cash Not Dispensed'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Stay at the ATM and check the dispenser slot'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.byType(TextField),
      900,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(
      find.byType(TextField),
      'Main branch ATM, 10:15, no cash dispensed',
    );
    await tester.tap(find.text('Save Note'));
    await tester.pumpAndSettle();

    final List<dynamic> cases =
        StorageService.instance.getJsonList('progress_problem_cases');
    expect(cases.length, 1);
    expect(cases.first['problemId'], 'cash_not_dispensed');
  });
}
