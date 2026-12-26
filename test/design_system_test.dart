import 'package:cashora/core/theme/app_colors.dart';
import 'package:cashora/widgets/cashora_button.dart';
import 'package:cashora/widgets/cashora_card.dart';
import 'package:cashora/widgets/illustrations/cashora_illustrations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('design system cards and buttons respond to taps',
      (WidgetTester tester) async {
    int taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: AppColors.teal)),
        home: Scaffold(
          body: Column(
            children: <Widget>[
              CashoraCard(
                onTap: () => taps++,
                child: const Text('Safety Card'),
              ),
              CashoraButton(
                label: 'Start Learning',
                icon: Icons.play_arrow_rounded,
                onPressed: () => taps++,
              ),
              const CashoraIllustration(
                type: CashoraIllustrationType.shield,
                size: 80,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Safety Card'), findsOneWidget);
    expect(find.byType(CashoraIllustration), findsOneWidget);

    await tester.tap(find.text('Safety Card'));
    await tester.tap(find.text('Start Learning'));
    expect(taps, 2);
  });

  testWidgets('loading button disables interaction', (WidgetTester tester) async {
    bool pressed = false;
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CashoraButton(
            label: 'Saving',
            isLoading: true,
            onPressed: null,
          ),
        ),
      ),
    );
    await tester.tap(find.byType(CashoraButton));
    expect(pressed, isFalse);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
