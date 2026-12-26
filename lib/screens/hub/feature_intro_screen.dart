import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class FeatureIntroScreen extends StatelessWidget {
  const FeatureIntroScreen({super.key, required this.feature});

  final String feature;

  @override
  Widget build(BuildContext context) {
    final _FeatureInfo info = _featureInfo(feature);
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: info.title,
              subtitle: info.subtitle,
              illustration: CashoraIllustration(type: info.illustration, size: 76),
              trailing: IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                CashoraCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(info.title, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 10),
                      Text(info.description,
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 16),
                      ...info.points.map(
                        (String point) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Icon(Icons.check_circle_rounded,
                                  size: 19, color: AppColors.teal),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(point,
                                    style: Theme.of(context).textTheme.bodyMedium),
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

  _FeatureInfo _featureInfo(String key) {
    switch (key) {
      case 'guides':
        return const _FeatureInfo(
          title: 'ATM Safety Guides',
          subtitle: 'Step-by-step lessons',
          description:
              'Build safe habits for every ATM visit, from choosing the location '
              'to protecting your card, PIN and receipt.',
          points: <String>[
            'Check surroundings before approaching the machine',
            'Inspect the card slot and keypad',
            'Shield your PIN and take everything with you',
          ],
          illustration: CashoraIllustrationType.atm,
        );
      case 'checklist':
        return const _FeatureInfo(
          title: 'ATM Safety Checklist',
          subtitle: 'Never miss a step',
          description:
              'Use interactive checklists before, during and after an ATM '
              'transaction to make safety a routine.',
          points: <String>[
            'Before ATM usage',
            'During ATM usage and after ATM usage',
            'Card, PIN and suspicious sign checks',
          ],
          illustration: CashoraIllustrationType.checklist,
        );
      case 'quiz':
        return const _FeatureInfo(
          title: 'Interactive Safety Quiz',
          subtitle: 'Learn by practising',
          description:
              'Answer multiple-choice questions with instant feedback and '
              'short explanations to strengthen your awareness.',
          points: <String>[
            'Four options for every question',
            'Instant explanation after each answer',
            'Track your score and quiz history',
          ],
          illustration: CashoraIllustrationType.quiz,
        );
      default:
        return const _FeatureInfo(
          title: 'Emergency Assistance',
          subtitle: 'Know what to do first',
          description:
              'Clear educational steps for common ATM problems such as a '
              'retained card, failed transaction or suspected fraud.',
          points: <String>[
            'Stay calm and do not share your PIN or OTP',
            'Note the ATM location, time and receipt details',
            'Contact your bank only through official channels',
          ],
          illustration: CashoraIllustrationType.emergency,
        );
    }
  }
}

class _FeatureInfo {
  const _FeatureInfo({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.points,
    required this.illustration,
  });

  final String title;
  final String subtitle;
  final String description;
  final List<String> points;
  final CashoraIllustrationType illustration;
}
