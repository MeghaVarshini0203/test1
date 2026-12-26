import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/guide_content.dart';
import '../../data/daily_safety_content.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ProgressService progress = ProgressService.instance;
    final String greeting = _greeting();
    final String tip = DailySafetyContent.tipForDay(DateTime.now());

    return Scaffold(
      body: ListenableBuilder(
        listenable: progress.revision,
        builder: (BuildContext context, Widget? child) => CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: CashoraGradientHeader(
                title: '$greeting, Learner',
                subtitle: AppConstants.tagline,
                height: 210,
                illustration: const CashoraIllustration(
                  type: CashoraIllustrationType.shield,
                  size: 86,
                ),
                trailing: StatusPill(
                  label: progress.safetyLevel,
                  icon: Icons.verified_user_rounded,
                  color: AppColors.tealLight,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.lg,
                AppSpacing.pageHorizontal,
                AppSpacing.xxxl,
              ),
              sliver: SliverList(
                delegate: SliverChildListDelegate(<Widget>[
                  _SafetyScoreCard(progress: progress),
                  const SizedBox(height: AppSpacing.xl),
                  const SectionHeader(
                    title: 'Quick Actions',
                    subtitle: 'Everything you need in one tap',
                    icon: Icons.bolt_rounded,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.08,
                    children: <Widget>[
                      _QuickActionCard(
                        title: 'Safety Guides',
                        subtitle: '8 essential lessons',
                        icon: Icons.menu_book_rounded,
                        color: AppColors.teal,
                        illustration: CashoraIllustrationType.atm,
                        onTap: () => context.push(AppRoutes.guides),
                      ),
                      _QuickActionCard(
                        title: 'Checklist',
                        subtitle: 'Before, during & after',
                        icon: Icons.fact_check_rounded,
                        color: AppColors.lightBlue,
                        illustration: CashoraIllustrationType.checklist,
                        onTap: () => context.push(AppRoutes.checklist),
                      ),
                      _QuickActionCard(
                        title: 'Safety Quiz',
                        subtitle: 'Test your knowledge',
                        icon: Icons.quiz_rounded,
                        color: AppColors.navySoft,
                        illustration: CashoraIllustrationType.quiz,
                        onTap: () => context.push(AppRoutes.quiz),
                      ),
                      _QuickActionCard(
                        title: 'Emergency Help',
                        subtitle: 'Quick action steps',
                        icon: Icons.support_agent_rounded,
                        color: AppColors.danger,
                        illustration: CashoraIllustrationType.emergency,
                        onTap: () => context.push(AppRoutes.emergency),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const SectionHeader(
                    title: 'Daily Safety Tip',
                    subtitle: 'A small habit that protects your money',
                    icon: Icons.lightbulb_outline_rounded,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _DailyTipCard(tip: tip),
                  const SizedBox(height: AppSpacing.xl),
                  const SectionHeader(
                    title: 'Important Alerts',
                    subtitle: 'Stay alert to common ATM traps',
                    icon: Icons.warning_amber_rounded,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...DailySafetyContent.alerts.map(
                    (Map<String, String> alert) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _AlertTile(alert: alert),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SectionHeader(
                    title: 'Recently Viewed',
                    subtitle: 'Pick up where you left off',
                    icon: Icons.history_rounded,
                    actionLabel: progress.recentlyViewed.isEmpty ? null : 'Guides',
                    onAction: () => context.push(AppRoutes.guides),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _RecentlyViewedCard(progress: progress),
                  const SizedBox(height: AppSpacing.xl),
                  _QuizShortcutCard(
                    bestScore: progress.bestQuizPercent,
                    attemptCount: progress.quizHistory.length,
                    onTap: () => context.push(AppRoutes.quiz),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Text(
                    AppConstants.educationalNotice,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.62),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _greeting() {
    final int hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

class _SafetyScoreCard extends StatelessWidget {
  const _SafetyScoreCard({required this.progress});

  final ProgressService progress;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int score = progress.overallPercent;
    return CashoraCard(
      tone: CashoraCardTone.navy,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 82,
            height: 82,
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                CircularProgressIndicator(
                  value: score / 100,
                  backgroundColor: AppColors.white.withValues(alpha: 0.14),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.tealLight),
                  strokeWidth: 8,
                  strokeCap: StrokeCap.round,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      '$score%',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      'Score',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.lightBlue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Your ATM Safety Score',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${progress.completedLessons.length} lessons • '
                  '${progress.learnedFlashcards.length} cards • '
                  '${progress.completedChallenges.length} challenges',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.lightBlue,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Continue Learning',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.tealLight,
                  ),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: score / 100,
                    minHeight: 6,
                    backgroundColor: AppColors.white.withValues(alpha: 0.14),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.teal),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.illustration,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final CashoraIllustrationType illustration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return CashoraCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              const Spacer(),
              CashoraIllustration(type: illustration, size: 32),
            ],
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.62),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyTipCard extends StatefulWidget {
  const _DailyTipCard({required this.tip});

  final String tip;

  @override
  State<_DailyTipCard> createState() => _DailyTipCardState();
}

class _DailyTipCardState extends State<_DailyTipCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return CashoraCard(
      tone: CashoraCardTone.sky,
      onTap: () => setState(() => _expanded = !_expanded),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.tips_and_updates_rounded,
                  color: AppColors.tealDark, size: 22),
              const SizedBox(width: 10),
              Text('Today’s Tip', style: theme.textTheme.titleMedium),
              const Spacer(),
              Icon(
                _expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                color: AppColors.navySoft,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(widget.tip, style: theme.textTheme.bodyMedium),
          if (_expanded) ...<Widget>[
            const SizedBox(height: 12),
            Text(
              'Small precautions like this reduce the risk of card fraud and '
              'make it easier to spot suspicious ATM activity.',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _AlertTile extends StatelessWidget {
  const _AlertTile({required this.alert});

  final Map<String, String> alert;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool high = alert['severity'] == 'high';
    final Color color = high ? AppColors.danger : AppColors.warning;
    return CashoraCard(
      tone: high ? CashoraCardTone.danger : CashoraCardTone.warning,
      onTap: () => showDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) => AlertDialog(
          title: Text(alert['title'] ?? ''),
          content: Text(alert['body'] ?? ''),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Got it'),
            ),
          ],
        ),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.warning_amber_rounded, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(alert['title'] ?? '', style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  alert['body'] ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}

class _RecentlyViewedCard extends StatelessWidget {
  const _RecentlyViewedCard({required this.progress});

  final ProgressService progress;

  @override
  Widget build(BuildContext context) {
    final List<String> recent = progress.recentlyViewed;
    if (recent.isEmpty) {
      return CashoraCard(
        child: Row(
          children: <Widget>[
            const Icon(Icons.history_toggle_off_rounded,
                color: AppColors.slateLight),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Topics you open will appear here for quick access.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );
    }
    return CashoraCard(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Column(
        children: recent.take(4).map((String id) {
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => context.push(AppRoutes.guideDetail, arguments: id),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.article_outlined,
                        size: 18, color: AppColors.teal),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        context.loc(id, _labelFor(id)),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, size: 18),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _labelFor(String id) =>
      GuideContent.byId(id)?.title ?? id.replaceAll('_', ' ');
}

class _QuizShortcutCard extends StatelessWidget {
  const _QuizShortcutCard({
    required this.bestScore,
    required this.attemptCount,
    required this.onTap,
  });

  final int bestScore;
  final int attemptCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return CashoraCard(
      tone: CashoraCardTone.teal,
      onTap: onTap,
      child: Row(
        children: <Widget>[
          const CashoraIllustration(
            type: CashoraIllustrationType.quiz,
            size: 66,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Ready for a Safety Quiz?',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  attemptCount == 0
                      ? '50+ questions • Instant feedback'
                      : '$attemptCount attempts • Best $bestScore%',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_rounded, color: AppColors.white),
        ],
      ),
    );
  }
}
