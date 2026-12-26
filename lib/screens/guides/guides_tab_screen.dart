import 'package:material_ui/material_ui.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class GuidesTabScreen extends StatelessWidget {
  const GuidesTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'Guides',
              subtitle: 'Practical lessons for safer ATM visits',
              illustration: const CashoraIllustration(
                type: CashoraIllustrationType.checklist,
                size: 74,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                const SectionHeader(
                  title: 'Learn Step by Step',
                  icon: Icons.menu_book_rounded,
                ),
                const SizedBox(height: AppSpacing.sm),
                CashoraCard(
                  onTap: () => context.push(AppRoutes.guides),
                  child: Row(
                    children: <Widget>[
                      const CashoraIllustration(
                          type: CashoraIllustrationType.atm, size: 58),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('ATM Safety Guide',
                                style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              '8 detailed lessons covering every stage of a '
                              'safe ATM transaction',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CashoraCard(
                  onTap: () => context.push(AppRoutes.checklist),
                  child: Row(
                    children: <Widget>[
                      const CashoraIllustration(
                          type: CashoraIllustrationType.checklist, size: 58),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('Interactive Checklists',
                                style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'Track your safety habits before, during and '
                              'after ATM usage',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CashoraCard(
                  tone: CashoraCardTone.sky,
                  onTap: () => context.push(AppRoutes.fraud),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.gpp_maybe_rounded,
                          color: AppColors.tealDark, size: 28),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text('Spot Fraud Early',
                            style: theme.textTheme.titleMedium),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
