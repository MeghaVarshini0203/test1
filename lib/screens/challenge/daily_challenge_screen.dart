import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/challenge_content.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({super.key});

  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  final ProgressService _progress = ProgressService.instance;
  final DateTime _today = DateTime.now();

  int get _streak {
    int count = 0;
    for (int offset = 0; offset < 30; offset++) {
      final DateTime day = DateTime(
        _today.year,
        _today.month,
        _today.day - offset,
      );
      if (_progress.completedChallenges.contains(
        ChallengeContent.dateKey(day),
      )) {
        count++;
      } else if (offset == 0) {
        continue;
      } else {
        break;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      body: ListenableBuilder(
        listenable: _progress.revision,
        builder: (BuildContext context, Widget? child) {
          final DailyChallenge challenge = ChallengeContent.forDate(_today);
          final String key = ChallengeContent.dateKey(_today);
          final bool done = _progress.completedChallenges.contains(key);
          final int streak = _streak;
          return CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: CashoraGradientHeader(
                title: 'Daily Safety Challenge',
                subtitle: 'One small habit each day',
                illustration: const CashoraIllustration(
                  type: CashoraIllustrationType.shield,
                  size: 74,
                ),
                trailing: IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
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
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: CashoraCard(
                          tone: CashoraCardTone.navy,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Icon(Icons.local_fire_department_rounded,
                                  color: AppColors.warning, size: 26),
                              const SizedBox(height: 6),
                              Text(
                                '$streak day${streak == 1 ? '' : 's'}',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                              Text(
                                'Current streak',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.lightBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CashoraCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Icon(Icons.emoji_events_rounded,
                                  color: AppColors.tealDark, size: 26),
                              const SizedBox(height: 6),
                              Text(
                                '${_progress.completedChallenges.length}',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: AppColors.navy,
                                ),
                              ),
                              Text(
                                'Days completed',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.slate,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text('Today’s Challenge', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  CashoraCard(
                    tone: done ? CashoraCardTone.teal : CashoraCardTone.sky,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Icon(
                              ChallengeContent.iconFor(challenge.iconName),
                              color: done ? AppColors.white : AppColors.tealDark,
                              size: 26,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                context.loc(
                                    'challenge_${challenge.dayIndex}',
                                    challenge.title),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color:
                                      done ? AppColors.white : AppColors.navy,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          context.loc(
                            'challenge_${challenge.dayIndex}_action',
                            challenge.action,
                          ),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: done ? AppColors.white : AppColors.navy,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Why it matters: ${context.loc('challenge_${challenge.dayIndex}_reason', challenge.reason)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: done
                                ? AppColors.tealLight
                                : AppColors.slate,
                          ),
                        ),
                        const SizedBox(height: 16),
                        CashoraButton(
                          label: done ? 'Completed Today' : 'Mark as Completed',
                          icon: done
                              ? Icons.check_circle_rounded
                              : Icons.task_alt_rounded,
                          type: done
                              ? CashoraButtonStyleType.tonal
                              : CashoraButtonStyleType.filled,
                          expand: true,
                          onPressed: done
                              ? null
                              : () async {
                                  await _progress.markChallengeCompleted(key);
                                  if (context.mounted) {
                                    context.showSnack('Challenge completed!');
                                  }
                                },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text('This Week’s Challenges',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  ...ChallengeContent.challenges.map((DailyChallenge item) {
                    final DateTime day = DateTime(
                      _today.year,
                      _today.month,
                      _today.day -
                          ((_today.weekday - item.dayIndex + 7) % 7),
                    );
                    final bool itemDone = _progress.completedChallenges
                        .contains(ChallengeContent.dateKey(day));
                    final bool isToday = item.dayIndex == _today.weekday % 7;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: CashoraCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              itemDone
                                  ? Icons.check_circle_rounded
                                  : ChallengeContent.iconFor(item.iconName),
                              color: itemDone
                                  ? AppColors.success
                                  : AppColors.tealDark,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    context.loc(
                                        'challenge_${item.dayIndex}',
                                        item.title),
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  if (isToday)
                                    Text(
                                      'Today',
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: AppColors.tealDark,
                                          ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ]),
              ),
            ),
          ],
        );
        },
      ),
    );
  }
}
