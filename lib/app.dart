import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/navigation/app_routes.dart';
import 'core/state/app_settings.dart';
import 'core/theme/app_theme.dart';

class CashoraApp extends StatelessWidget {
  const CashoraApp({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    return AppSettingsScope(
      settings: settings,
      child: ListenableBuilder(
        listenable: settings,
        builder: (BuildContext context, Widget? child) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: settings.themeMode,
            locale: settings.locale,
            supportedLocales: const <Locale>[Locale('en'), Locale('ta')],
            onGenerateRoute: AppRoutes.generateRoute,
            initialRoute: AppRoutes.splash,
          );
        },
      ),
    );
  }
}
