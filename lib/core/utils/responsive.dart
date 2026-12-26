import 'package:material_ui/material_ui.dart';

class Responsive {
  static bool isCompact(BuildContext context) =>
      MediaSize.of(context).width < 360;

  static bool isTablet(BuildContext context) =>
      MediaSize.of(context).width >= 600;

  static double horizontalPadding(BuildContext context) =>
      isTablet(context) ? 32 : 20;

  static int gridColumns(BuildContext context, {int compact = 2, int wide = 3}) =>
      isTablet(context) ? wide : compact;

  static double scaled(BuildContext context, double base) {
    final double width = MediaSize.of(context).width;
    final double factor = (width / 390).clamp(0.86, 1.18);
    return base * factor;
  }
}

class MediaSize {
  static Size of(BuildContext context) => MediaQuery.sizeOf(context);
}
