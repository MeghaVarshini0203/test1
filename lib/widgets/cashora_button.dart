import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';

enum CashoraButtonStyleType { filled, outlined, tonal, text }

class CashoraButton extends StatelessWidget {
  const CashoraButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.type = CashoraButtonStyleType.filled,
    this.isLoading = false,
    this.expand = false,
    this.height = 52,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final CashoraButtonStyleType type;
  final bool isLoading;
  final bool expand;
  final double height;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Widget child = isLoading
        ? SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(
                type == CashoraButtonStyleType.filled
                    ? AppColors.white
                    : colors.primary,
              ),
            ),
          )
        : Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 19),
                const SizedBox(width: 8),
              ],
              Flexible(child: Text(label)),
            ],
          );

    final TextStyle textStyle = const TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w700,
    );

    final ButtonStyle style = switch (type) {
      CashoraButtonStyleType.filled => FilledButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: AppColors.white,
          minimumSize: Size(expand ? double.infinity : 120, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textStyle,
        ),
      CashoraButtonStyleType.outlined => OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          minimumSize: Size(expand ? double.infinity : 120, height),
          side: BorderSide(color: colors.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textStyle,
        ),
      CashoraButtonStyleType.tonal => ButtonStyle(
          backgroundColor: WidgetStatePropertyAll<Color>(
            colors.primary.withValues(alpha: 0.12),
          ),
          foregroundColor: WidgetStatePropertyAll<Color>(colors.primary),
          minimumSize: WidgetStatePropertyAll<Size>(
            Size(expand ? double.infinity : 120, height),
          ),
          shape: WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
          ),
          textStyle: WidgetStatePropertyAll<TextStyle>(textStyle),
        ),
      CashoraButtonStyleType.text => TextButton.styleFrom(
          foregroundColor: colors.primary,
          minimumSize: Size(expand ? double.infinity : 80, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textStyle,
        ),
    };

    final VoidCallback? action = isLoading ? null : onPressed;
    return switch (type) {
      CashoraButtonStyleType.filled ||
      CashoraButtonStyleType.tonal =>
        FilledButton(onPressed: action, style: style, child: child),
      CashoraButtonStyleType.outlined =>
        OutlinedButton(onPressed: action, style: style, child: child),
      CashoraButtonStyleType.text =>
        TextButton(onPressed: action, style: style, child: child),
    };
  }
}
