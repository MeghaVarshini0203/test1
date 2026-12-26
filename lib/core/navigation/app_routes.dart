import 'package:material_ui/material_ui.dart';

import '../../screens/home/foundation_home_screen.dart';
import '../../screens/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FoundationHomeScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<dynamic>(
          builder: (_) => const FoundationHomeScreen(),
          settings: settings,
        );
    }
  }

  static Future<T?> push<T>(BuildContext context, String routeName, {Object? arguments}) {
    return Navigator.of(context).pushNamed<T>(routeName, arguments: arguments);
  }
}
