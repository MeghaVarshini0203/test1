import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/fraud_content.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class FraudAwarenessScreen extends StatefulWidget {
  const FraudAwarenessScreen({super.key});

  @override
  State<FraudAwarenessScreen> createState() => _FraudAwarenessScreenState();
}

class _FraudAwarenessScreenState extends State<FraudAwarenessScreen> {
  String? _expandedId = FraudContent.topics.first.id;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'Fraud Awareness',
              subtitle: 'Recognise ATM tricks before they happen',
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
                CashoraCard(
                  tone: CashoraCardTone.warning,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(Icons.verified_user_rounded,
                          color: AppColors.warning),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('Golden Rule',
                                style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'No bank official will ever ask for your PIN, OTP, CVV or card number. Stop, step away and call the official bank helpline.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Common ATM Fraud Methods',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Tap a method to see warning signs and protection steps.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color:
                        theme.colorScheme.onSurface.withValues(alpha: 0.68),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ...FraudContent.topics.map((FraudTopic topic) {
                  final bool open = _expandedId == topic.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CashoraCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          InkWell(
                            onTap: () => setState(
                                () => _expandedId = open ? null : topic.id),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: AppColors.skyPale,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(topic.icon,
                                      color: AppColors.tealDark, size: 22),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        context.loc(topic.id, topic.title),
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        topic.category,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              color: AppColors.tealDark,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  open
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  color: AppColors.navy,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            context.loc('${topic.id}_summary', topic.summary),
                            style: theme.textTheme.bodyMedium,
                          ),
                          if (open) ...<Widget>[
                            const SizedBox(height: 14),
                            const Divider(height: 1),
                            const SizedBox(height: 12),
                            Text(
                              'How it works',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              context.loc(
                                  '${topic.id}_how', topic.howItWorks),
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 12),
                            _BulletList(
                              title: 'Warning signs',
                              tone: CashoraCardTone.warning,
                              items: topic.warningSigns,
                              prefix: '${topic.id}_warn',
                            ),
                            const SizedBox(height: 12),
                            _BulletList(
                              title: 'How to protect yourself',
                              tone: CashoraCardTone.sky,
                              items: topic.protection,
                              prefix: '${topic.id}_protect',
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                CashoraCard(
                  tone: CashoraCardTone.navy,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('If You Suspect Fraud',
                          style: theme.textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Cancel the transaction, keep your card, note the ATM location and time, inform your bank through its official app or helpline, and change your PIN if exposed.',
                        style: theme.textTheme.bodySmall,
                      ),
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

class _BulletList extends StatelessWidget {
  const _BulletList({
    required this.title,
    required this.tone,
    required this.items,
    required this.prefix,
  });

  final String title;
  final CashoraCardTone tone;
  final List<String> items;
  final String prefix;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color accent = tone == CashoraCardTone.warning
        ? AppColors.warning
        : AppColors.tealDark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tone == CashoraCardTone.warning
            ? const Color(0xFFFFF5E1)
            : AppColors.skyPale,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(color: accent),
          ),
          const SizedBox(height: 6),
          ...items.asMap().entries.map(
            (MapEntry<int, String> entry) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(Icons.circle, size: 7, color: accent),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      context.loc('${prefix}_${entry.key}', entry.value),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
