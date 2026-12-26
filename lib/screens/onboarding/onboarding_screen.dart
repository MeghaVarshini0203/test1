import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/navigation/app_routes.dart';
import '../../core/storage/storage_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const String _completedKey = 'onboarding_completed';
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const List<_OnboardingPage> _pages = <_OnboardingPage>[
    _OnboardingPage(
      title: 'ATM Safety Awareness',
      description:
          'Learn how to choose a safe ATM, protect your privacy and complete '
          'every transaction with confidence.',
      points: <String>[
        'Check the surroundings before you approach',
        'Keep your PIN completely private',
        'Collect your card, cash and receipt',
      ],
      illustration: CashoraIllustrationType.atm,
      accent: AppColors.lightBlue,
    ),
    _OnboardingPage(
      title: 'ATM Fraud Prevention',
      description:
          'Recognise skimmers, fake keypads, shoulder surfing and assistance '
          'scams before they put your money at risk.',
      points: <String>[
        'Inspect the card slot and keypad',
        'Never accept help from strangers',
        'Report suspicious devices to your bank',
      ],
      illustration: CashoraIllustrationType.fraud,
      accent: AppColors.warning,
    ),
    _OnboardingPage(
      title: 'Customer Rights and Protection',
      description:
          'Understand what to do when a transaction fails, your card is '
          'retained or an unfamiliar debit appears.',
      points: <String>[
        'Know your complaint and escalation rights',
        'Save receipts and transaction references',
        'Verify official RBI and bank guidance',
      ],
      illustration: CashoraIllustrationType.rights,
      accent: AppColors.teal,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await StorageService.instance.setBool(_completedKey, true);
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.main);
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isLast = _currentPage == _pages.length - 1;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: theme.brightness == Brightness.dark
                ? <Color>[AppColors.navyDeep, const Color(0xFF0C243B)]
                : <Color>[AppColors.skyPale, AppColors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageHorizontal,
                  vertical: AppSpacing.sm,
                ),
                child: Row(
                  children: <Widget>[
                    Text(
                      AppConstants.appName,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.brightness == Brightness.dark
                            ? AppColors.white
                            : AppColors.navy,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    if (!isLast)
                      TextButton(
                        onPressed: _finish,
                        child: const Text('Skip'),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (int index) =>
                      setState(() => _currentPage = index),
                  itemBuilder: (BuildContext context, int index) =>
                      _buildPage(_pages[index], theme),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageHorizontal,
                  AppSpacing.md,
                  AppSpacing.pageHorizontal,
                  AppSpacing.xxl,
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List<Widget>.generate(
                        _pages.length,
                        (int i) => _buildIndicator(i == _currentPage),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    CashoraButton(
                      label: isLast ? 'Get Started' : 'Next',
                      icon: isLast
                          ? Icons.check_circle_outline_rounded
                          : Icons.arrow_forward_rounded,
                      expand: true,
                      onPressed: _next,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Educational only • No banking credentials collected',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardingPage page, ThemeData theme) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool compact = constraints.maxHeight < 520;
        final double illustrationSize = compact ? 72 : 128;
        final double circlePadding = compact ? 16 : 32;
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageHorizontal,
                vertical: AppSpacing.lg,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.all(circlePadding),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: page.accent.withValues(alpha: 0.14),
                    ),
                    child: CashoraIllustration(
                      type: page.illustration,
                      size: illustrationSize,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    page.description,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.76),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ...page.points.map(
                    (String point) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: <Widget>[
                          Icon(Icons.check_circle_rounded,
                              size: 19, color: AppColors.teal),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(point, style: theme.textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildIndicator(bool active) {
    return AnimatedContainer(
      duration: AppMotion.normal,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 28 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? AppColors.teal : AppColors.slateLight.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(99),
      ),
    );
  }
}

class _OnboardingPage {
  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.points,
    required this.illustration,
    required this.accent,
  });

  final String title;
  final String description;
  final List<String> points;
  final CashoraIllustrationType illustration;
  final Color accent;
}
