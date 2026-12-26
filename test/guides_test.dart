import 'package:cashora/core/storage/storage_service.dart';
import 'package:cashora/data/content/guide_content.dart';
import 'package:cashora/screens/guides/guide_detail_screen.dart';
import 'package:cashora/screens/guides/guide_list_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.instance.init();
  });

  testWidgets('guide list shows all eight topics', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: GuideListScreen()));
    await tester.scrollUntilVisible(
      find.textContaining('ATM Safety Basics'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('ATM Safety Basics'), findsOneWidget);
    expect(GuideContent.guides.length, 8);
  });

  testWidgets('guide detail marks learned and bookmarks',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: GuideDetailScreen(guideId: 'pin_privacy')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Protecting PIN Privacy'), findsOneWidget);
    await tester.tap(find.byTooltip('Bookmark this guide'));
    await tester.pumpAndSettle();
    expect(
      StorageService.instance.getStringList('progress_bookmarks'),
      contains('pin_privacy'),
    );

    await tester.scrollUntilVisible(
      find.text('Mark as Learned'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Mark as Learned'));
    await tester.pumpAndSettle();
    expect(
      StorageService.instance.getStringList('progress_completed_lessons'),
      contains('pin_privacy'),
    );
  });
}
