import 'package:cashora/screens/fraud/fraud_awareness_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('fraud awareness expands methods and shows guidance',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: FraudAwarenessScreen()));
    expect(find.text('ATM Skimming'), findsOneWidget);
    expect(find.text('How it works'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Shoulder Surfing'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Shoulder Surfing'));
    await tester.pumpAndSettle();
    expect(find.text('Shoulder Surfing'), findsOneWidget);
    expect(find.textContaining('Always shield the keypad'), findsOneWidget);
  });
}
