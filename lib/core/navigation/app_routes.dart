import 'package:material_ui/material_ui.dart';

import '../../screens/challenge/daily_challenge_screen.dart';
import '../../screens/checklist/checklist_screen.dart';
import '../../screens/guides/guide_detail_screen.dart';
import '../../screens/fraud/fraud_awareness_screen.dart';
import '../../screens/guides/guide_list_screen.dart';
import '../../screens/home/foundation_home_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/hub/feature_intro_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/problems/problem_solver_screen.dart';
import '../../screens/quiz/quiz_screen.dart';
import '../../screens/rights/customer_rights_screen.dart';
import '../../screens/shell/main_shell.dart';
import '../../screens/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String main = '/main';
  static const String home = '/';
  static const String guides = '/guides';
  static const String guideDetail = '/guide_detail';
  static const String checklist = '/checklist';
  static const String quiz = '/quiz';
  static const String challenge = '/challenge';
  static const String flashcards = '/flashcards';
  static const String scenarios = '/scenarios';
  static const String progress = '/progress';
  static const String fraud = '/fraud';
  static const String problems = '/problems';
  static const String rights = '/rights';
  static const String emergency = '/emergency';
  static const String foundation = '/foundation';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _route(const SplashScreen(), settings);
      case onboarding:
        return _route(const OnboardingScreen(), settings);
      case main:
        return _route(const MainShell(), settings);
      case home:
        return _route(const HomeScreen(), settings);
      case guides:
        return _route(const GuideListScreen(), settings);
      case guideDetail:
        final String id = settings.arguments is String
            ? settings.arguments as String
            : 'atm_basics';
        return _route(GuideDetailScreen(guideId: id), settings);
      case checklist:
        return _route(const ChecklistScreen(), settings);
      case quiz:
        return _route(const QuizScreen(), settings);
      case challenge:
        return _route(const DailyChallengeScreen(), settings);
      case flashcards:
        return _route(const FeatureIntroScreen(feature: 'flashcards'), settings);
      case scenarios:
        return _route(const FeatureIntroScreen(feature: 'scenarios'), settings);
      case progress:
        return _route(const FeatureIntroScreen(feature: 'progress'), settings);
      case fraud:
        return _route(const FraudAwarenessScreen(), settings);
      case problems:
        return _route(const ProblemSolverScreen(), settings);
      case rights:
        return _route(const CustomerRightsScreen(), settings);
      case emergency:
        return _route(const FeatureIntroScreen(feature: 'emergency'), settings);
      case foundation:
        return _route(const FoundationHomeScreen(), settings);
      default:
        return _route(const MainShell(), settings);
    }
  }

  static Route<dynamic> _route(Widget screen, RouteSettings settings) =>
      MaterialPageRoute<dynamic>(builder: (_) => screen, settings: settings);

  static Future<T?> push<T>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.of(context).pushNamed<T>(routeName, arguments: arguments);
  }
}
