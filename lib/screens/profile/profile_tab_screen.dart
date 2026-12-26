import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class ProfileTabScreen extends StatelessWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ProgressService progress = ProgressService.instance;
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'Profile',
              subtitle: AppConstants.tagline,
              illustration: const CashoraIllustration(
                type: CashoraIllustrationType.shield,
                size: 74,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                CashoraCard(
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.teal.withValues(alpha: 0.16),
                        child: const Icon(Icons.person_rounded,
                            size: 30, color: AppColors.tealDark),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('Cashora Learner',
                                style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              '${progress.safetyLevel} • ${progress.overallPercent}% Safety Score',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.tealDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                CashoraCard(
                  onTap: () => context.push(AppRoutes.progress),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.insights_rounded, color: AppColors.teal),
                      const SizedBox(width: 12),
                      Expanded(child: Text('Learning Progress',
                          style: theme.textTheme.titleSmall)),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                CashoraCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Privacy First',
                          style: theme.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(AppConstants.educationalNotice,
                          style: theme.textTheme.bodySmall),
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
