import 'package:material_ui/material_ui.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/daily_safety_content.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<_DiscoverItem> items = <_DiscoverItem>[
      const _DiscoverItem(
        title: 'Fraud Awareness',
        description: 'Skimmers, shoulder surfing, card trapping and scam calls',
        icon: Icons.gpp_maybe_rounded,
        route: AppRoutes.fraud,
        illustration: CashoraIllustrationType.fraud,
      ),
      const _DiscoverItem(
        title: 'Transaction Problems',
        description: 'Debited but no cash, retained card or unknown debit',
        icon: Icons.receipt_long_rounded,
        route: AppRoutes.problems,
        illustration: CashoraIllustrationType.atm,
      ),
      const _DiscoverItem(
        title: 'Customer Banking Rights',
        description: 'Indian banking complaint and escalation guidance',
        icon: Icons.balance_rounded,
        route: AppRoutes.rights,
        illustration: CashoraIllustrationType.rights,
      ),
      const _DiscoverItem(
        title: 'Emergency Assistance',
        description: 'Immediate educational steps for urgent ATM issues',
        icon: Icons.emergency_rounded,
        route: AppRoutes.emergency,
        illustration: CashoraIllustrationType.emergency,
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'Discover',
              subtitle: 'Explore safety topics that matter',
              illustration: const CashoraIllustration(
                type: CashoraIllustrationType.atm,
                size: 74,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                const SectionHeader(
                  title: 'Explore Topics',
                  subtitle: 'Tap a topic to learn more',
                  icon: Icons.explore_rounded,
                ),
                const SizedBox(height: AppSpacing.sm),
                ...items.map(
                  (_DiscoverItem item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CashoraCard(
                      onTap: () => context.push(item.route),
                      child: Row(
                        children: <Widget>[
                          CashoraIllustration(
                            type: item.illustration,
                            size: 52,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Icon(item.icon,
                                        size: 18, color: AppColors.teal),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.description,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                CashoraCard(
                  tone: CashoraCardTone.sky,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Safety Reminder',
                          style: theme.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        DailySafetyContent.tipForDay(DateTime.now()),
                        style: theme.textTheme.bodyMedium,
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

class _DiscoverItem {
  const _DiscoverItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
    required this.illustration,
  });

  final String title;
  final String description;
  final IconData icon;
  final String route;
  final CashoraIllustrationType illustration;
}
