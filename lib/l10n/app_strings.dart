import 'package:material_ui/material_ui.dart';

const Map<String, String> _english = <String, String>{
  'app_name': 'Cashora',
  'tagline': 'Your Safety, Our Priority.',
  'educational_only': 'Educational application only',
};

String tr(BuildContext context, String key, [String? fallback]) {
  final Locale locale = Localizations.maybeLocaleOf(context) ?? const Locale('en');
  if (locale.languageCode == 'ta') {
    final String? tamil = tamilStrings[key];
    if (tamil != null && tamil.isNotEmpty) return tamil;
  }
  return _english[key] ?? fallback ?? key;
}

Map<String, String> tamilStrings = <String, String>{};

Map<String, String> contentTamilStrings = <String, String>{};

String localizedText(BuildContext context, String id, String english) {
  final Locale locale = Localizations.maybeLocaleOf(context) ?? const Locale('en');
  if (locale.languageCode == 'ta') {
    return contentTamilStrings[id] ?? english;
  }
  return english;
}
