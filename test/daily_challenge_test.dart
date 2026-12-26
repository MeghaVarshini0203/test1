import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/data/content/challenge_content.dart';
import 'package:cashora/screens/challenge/daily_challenge_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('daily challenge can be completed and persists streak',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: DailyChallengeScreen()));
    expect(find.text('Today’s Challenge'), findsOneWidget);
    await tester.tap(find.text('Mark as Completed'));
    await tester.pumpAndSettle();

    final String expected =
        ChallengeContent.dateKey(DateTime.now());
    expect(
      StorageService.instance.getStringList('progress_completed_challenges'),
      contains(expected),
    );
    expect(find.text('1 day'), findsOneWidget);
  });
}
