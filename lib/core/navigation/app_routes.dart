import 'package:material_ui/material_ui.dart';

import '../../screens/home/foundation_home_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/hub/feature_intro_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String guides = '/guides';
  static const String checklist = '/checklist';
  static const String quiz = '/quiz';
  static const String emergency = '/emergency';
  static const String foundation = '/foundation';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case onboarding:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const OnboardingScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case guides:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FeatureIntroScreen(feature: 'guides'),
          settings: settings,
        );
      case checklist:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FeatureIntroScreen(feature: 'checklist'),
          settings: settings,
        );
      case quiz:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FeatureIntroScreen(feature: 'quiz'),
          settings: settings,
        );
      case emergency:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FeatureIntroScreen(feature: 'emergency'),
          settings: settings,
        );
      case foundation:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FoundationHomeScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
    }
  }

  static Future<T?> push<T>(BuildContext context, String routeName, {Object? arguments}) {
    return Navigator.of(context).pushNamed<T>(routeName, arguments: arguments);
  }
}
