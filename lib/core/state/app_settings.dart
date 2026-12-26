import 'package:material_ui/material_ui.dart';

import '../storage/storage_service.dart';

class AppSettings extends ChangeNotifier {
  static const String _themeKey = 'settings_theme_mode';
  static const String _localeKey = 'settings_locale';

  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('en');

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  void load() {
    final StorageService store = StorageService.instance;
    _themeMode = _decodeTheme(store.getString(_themeKey));
    final String language = store.getString(_localeKey, defaultValue: 'en');
    _locale = Locale(language);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await StorageService.instance.setString(_themeKey, _encodeTheme(mode));
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    await StorageService.instance.setString(_localeKey, locale.languageCode);
    notifyListeners();
  }

  String _encodeTheme(ThemeMode mode) => switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };

  ThemeMode _decodeTheme(String value) => switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
}

class AppSettingsScope extends InheritedNotifier<AppSettings> {
  const AppSettingsScope({
    super.key,
    required AppSettings settings,
    required super.child,
  }) : super(notifier: settings);

  static AppSettings of(BuildContext context) {
    final AppSettingsScope? scope =
        context.dependOnInheritedWidgetOfExactType<AppSettingsScope>();
    if (scope == null) {
      throw StateError('AppSettingsScope is missing from the widget tree');
    }
    return scope.notifier!;
  }
}
