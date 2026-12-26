import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';

enum CashoraCardTone { neutral, navy, teal, sky, warning, danger }

class CashoraCard extends StatelessWidget {
  const CashoraCard({
    super.key,
    required this.child,
    this.onTap,
    this.tone = CashoraCardTone.neutral,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.margin,
    this.borderColor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final CashoraCardTone tone;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final Color background = switch (tone) {
      CashoraCardTone.navy => AppColors.navy,
      CashoraCardTone.teal => dark ? AppColors.tealDark : AppColors.teal,
      CashoraCardTone.sky => dark ? const Color(0xFF123250) : AppColors.sky,
      CashoraCardTone.warning => dark
          ? const Color(0xFF4A3410)
          : const Color(0xFFFFF5E1),
      CashoraCardTone.danger => dark
          ? const Color(0xFF4A1F24)
          : const Color(0xFFFFECEE),
      CashoraCardTone.neutral => colors.surface,
    };

    final bool onDark = tone == CashoraCardTone.navy || tone == CashoraCardTone.teal;

    Widget content = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: borderColor ??
              (onDark
                  ? Colors.white.withValues(alpha: 0.12)
                  : (dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : AppColors.divider)),
        ),
        boxShadow: onTap == null
            ? null
            : <BoxShadow>[
                BoxShadow(
                  color: AppColors.navy.withValues(alpha: dark ? 0.18 : 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: DefaultTextStyle.merge(
        style: onDark ? const TextStyle(color: AppColors.white) : null,
        child: child,
      ),
    );

    if (onTap != null) {
      content = Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: content,
        ),
      );
    }
    return content;
  }
}
