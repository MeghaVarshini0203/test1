import 'package:cashora/screens/rights/customer_rights_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('customer rights show details and grievance steps',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: CustomerRightsScreen()));
    expect(find.text('Right to Safe Banking'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Right to Escalate'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Right to Escalate'));
    await tester.pumpAndSettle();
    expect(find.text('How to File a Grievance'), findsOneWidget);
    expect(
      find.textContaining('approach the banking regulator or Ombudsman'),
      findsOneWidget,
    );
  });
}
