import 'package:material_ui/material_ui.dart';

import '../../l10n/app_strings.dart';

extension CashoraContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  String tr(String key, [String? fallback]) => translate(this, key, fallback);

  String loc(String id, String english) =>
      localizedText(this, id, english);

  Future<T?> push<T>(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);

  void pop<T>([T? result]) => Navigator.of(this).pop<T>(result);

  void showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? const Color(0xFFE5484D) : const Color(0xFF0B1F3A),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          margin: const EdgeInsets.all(16),
        ),
      );
  }
}

String translate(BuildContext context, String key, [String? fallback]) =>
    tr(context, key, fallback);
