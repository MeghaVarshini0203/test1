import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/rights_content.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class CustomerRightsScreen extends StatefulWidget {
  const CustomerRightsScreen({super.key});

  @override
  State<CustomerRightsScreen> createState() => _CustomerRightsScreenState();
}

class _CustomerRightsScreenState extends State<CustomerRightsScreen> {
  String? _expandedId = RightsContent.rights.first.id;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'Customer Banking Rights',
              subtitle: 'Know what you are entitled to',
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
                  tone: CashoraCardTone.sky,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(Icons.info_outline_rounded,
                          color: AppColors.navy),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'This guide is general educational information. Exact rights and timelines vary by country and bank; always check your bank’s official charter.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Your Key Rights', style: theme.textTheme.titleLarge),
                const SizedBox(height: 12),
                ...RightsContent.rights.map((BankingRight right) {
                  final bool open = _expandedId == right.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CashoraCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          InkWell(
                            onTap: () => setState(
                                () => _expandedId = open ? null : right.id),
                            child: Row(
                              children: <Widget>[
                                Icon(right.icon,
                                    color: AppColors.tealDark, size: 22),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    context.loc(right.id, right.title),
                                    style: theme.textTheme.titleMedium,
                                  ),
                                ),
                                Icon(
                                  open
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            context.loc(
                                '${right.id}_summary', right.summary),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.72),
                            ),
                          ),
                          if (open) ...<Widget>[
                            const SizedBox(height: 10),
                            ...right.details.asMap().entries.map(
                              (MapEntry<int, String> entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Icon(Icons.circle,
                                        size: 7, color: AppColors.tealDark),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        context.loc(
                                          '${right.id}_detail_${entry.key}',
                                          entry.value,
                                        ),
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: AppSpacing.lg),
                CashoraCard(
                  tone: CashoraCardTone.navy,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'How to File a Grievance',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      ...RightsContent.grievanceSteps.asMap().entries.map(
                        (MapEntry<int, String> entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              CircleAvatar(
                                radius: 12,
                                backgroundColor: AppColors.teal,
                                child: Text(
                                  '${entry.key + 1}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  context.loc(
                                    'grievance_${entry.key}', entry.value),
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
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
