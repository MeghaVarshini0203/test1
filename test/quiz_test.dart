import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/data/content/quiz_content.dart';
import 'package:cashora/screens/quiz/quiz_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('quiz scores answers and records result',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));
    for (int i = 0; i < QuizContent.questions.length; i++) {
      final QuizQuestion q = QuizContent.questions[i];
      final String correct = q.options[q.correctIndex];
      await tester.scrollUntilVisible(
        find.text(correct),
        600,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(correct));
      await tester.pumpAndSettle();
      final String label =
          i + 1 == QuizContent.questions.length ? 'See Result' : 'Next Question';
      await tester.scrollUntilVisible(
        find.text(label),
        600,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    expect(find.text('Quiz Complete'), findsOneWidget);
    expect(find.text('10 / 10 correct'), findsOneWidget);
    final List<dynamic> history =
        StorageService.instance.getJsonList('progress_quiz_history');
    expect(history.length, 1);
    expect(history.first['percent'], 100);
  });
}
