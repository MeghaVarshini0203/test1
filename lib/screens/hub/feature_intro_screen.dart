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
      case 'fraud':
        return const _FeatureInfo(
          title: 'Fraud Awareness',
          subtitle: 'Recognise the warning signs',
          description:
              'Learn how skimmers, shoulder surfers, fake helpers and '
              'misleading messages target ATM users.',
          points: <String>[
            'Inspect card slots, keypads and surroundings',
            'Never reveal your PIN or OTP to anyone',
            'Report suspicious devices through official bank channels',
          ],
          illustration: CashoraIllustrationType.fraud,
        );
      case 'problems':
        return const _FeatureInfo(
          title: 'Transaction Problem Solver',
          subtitle: 'What to do when things go wrong',
          description:
              'Step-by-step educational guidance for failed transactions, '
              'retained cards and unexpected debits.',
          points: <String>[
            'Note the ATM location, time and error message',
            'Preserve your receipt and transaction reference',
            'Raise a complaint with your bank promptly',
          ],
          illustration: CashoraIllustrationType.atm,
        );
      case 'rights':
        return const _FeatureInfo(
          title: 'Customer Banking Rights',
          subtitle: 'Know your rights',
          description:
              'Understand Indian banking customer rights for ATM failures, '
              'unauthorised debits and complaint escalation.',
          points: <String>[
            'Report failed or unauthorised transactions quickly',
            'Ask for a complaint acknowledgement reference',
            'Verify exact rules with official RBI and bank sources',
          ],
          illustration: CashoraIllustrationType.rights,
        );
      case 'challenge':
        return const _FeatureInfo(
          title: 'Daily Safety Challenge',
          subtitle: 'One habit every day',
          description:
              'Practise one ATM safety question and one real-world habit '
              'each day to build lasting awareness.',
          points: <String>[
            'A fresh question every day',
            'Practical safety challenge to try',
            'Earn badges as you complete challenges',
          ],
          illustration: CashoraIllustrationType.checklist,
        );
      case 'flashcards':
        return const _FeatureInfo(
          title: 'Safety Flashcards',
          subtitle: 'Quick revision',
          description:
              'Tap cards to reveal concise answers on ATM safety, fraud '
              'prevention, PIN protection and customer rights.',
          points: <String>[
            'Flip cards for instant answers',
            'Mark cards as learned',
            'Revise in random order',
          ],
          illustration: CashoraIllustrationType.quiz,
        );
      case 'scenarios':
        return const _FeatureInfo(
          title: 'Real-Life Scenarios',
          subtitle: 'Decide what you would do',
          description:
              'Work through realistic ATM situations and compare your '
              'response with recommended safe actions.',
          points: <String>[
            'Choose from practical response options',
            'Understand why one response is safest',
            'Track completed scenarios',
          ],
          illustration: CashoraIllustrationType.emergency,
        );
      case 'progress':
        return const _FeatureInfo(
          title: 'Learning Progress',
          subtitle: 'Your safety journey',
          description:
              'See your completed lessons, quiz scores, flashcards learned, '
              'challenges and achievement badges in one place.',
          points: <String>[
            'Overall ATM Safety Score',
            'Activity-wise statistics',
            'Achievement badges earned',
          ],
          illustration: CashoraIllustrationType.shield,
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
