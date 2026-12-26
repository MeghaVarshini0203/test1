import 'package:material_ui/material_ui.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class ActivitiesTabScreen extends StatelessWidget {
  const ActivitiesTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ProgressService progress = ProgressService.instance;
    final List<_ActivityItem> items = <_ActivityItem>[
      const _ActivityItem(
        title: 'Interactive Quiz',
        subtitle: '50+ questions with instant explanations',
        icon: Icons.quiz_rounded,
        route: AppRoutes.quiz,
        color: AppColors.teal,
      ),
      const _ActivityItem(
        title: 'Daily Challenge',
        subtitle: 'One practical safety task each day',
        icon: Icons.calendar_today_rounded,
        route: AppRoutes.challenge,
        color: AppColors.lightBlue,
      ),
      const _ActivityItem(
        title: 'Safety Flashcards',
        subtitle: '40+ tap-to-reveal learning cards',
        icon: Icons.style_rounded,
        route: AppRoutes.flashcards,
        color: AppColors.warning,
      ),
      const _ActivityItem(
        title: 'Real-Life Scenarios',
        subtitle: 'Practise what you would do next',
        icon: Icons.psychology_rounded,
        route: AppRoutes.scenarios,
        color: AppColors.navySoft,
      ),
      const _ActivityItem(
        title: 'Learning Progress',
        subtitle: 'Scores, badges and completion stats',
        icon: Icons.insights_rounded,
        route: AppRoutes.progress,
        color: AppColors.tealDark,
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'Activities',
              subtitle: 'Practise, play and build safe habits',
              illustration: const CashoraIllustration(
                type: CashoraIllustrationType.quiz,
                size: 74,
              ),
              trailing: StatusPill(
                label: '${progress.overallPercent}% complete',
                icon: Icons.auto_awesome_rounded,
                color: AppColors.tealLight,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                const SectionHeader(
                  title: 'Choose an Activity',
                  icon: Icons.emoji_events_rounded,
                ),
                const SizedBox(height: AppSpacing.sm),
                ...items.map(
                  (_ActivityItem item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CashoraCard(
                      onTap: () => context.push(item.route),
                      child: Row(
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: item.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(item.icon,
                                color: item.color, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(item.title,
                                    style: theme.textTheme.titleSmall),
                                const SizedBox(height: 2),
                                Text(item.subtitle,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.68),
                                    )),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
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

class _ActivityItem {
  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.color,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Color color;
}
