import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/quiz_content.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final ProgressService _progress = ProgressService.instance;
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _finished = false;
  final List<int?> _answers = List<int?>.filled(
    QuizContent.questions.length,
    null,
  );

  QuizQuestion get _current => QuizContent.questions[_index];

  Future<void> _submitAnswer(int optionIndex) async {
    if (_selected != null) return;
    final bool correct = optionIndex == _current.correctIndex;
    setState(() {
      _selected = optionIndex;
      _answers[_index] = optionIndex;
      if (correct) _score++;
    });
  }

  Future<void> _next() async {
    if (_selected == null) return;
    if (_index + 1 >= QuizContent.questions.length) {
      await _progress.addQuizResult(_score, QuizContent.questions.length);
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _index++;
      _selected = null;
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selected = null;
      _finished = false;
      for (int i = 0; i < _answers.length; i++) {
        _answers[i] = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: 'ATM Safety Quiz',
              subtitle: '${QuizContent.questions.length} questions to test your habits',
              illustration: const CashoraIllustration(
                type: CashoraIllustrationType.quiz,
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
                if (!_finished) ...<Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: (_index + 1) / QuizContent.questions.length,
                      minHeight: 8,
                      backgroundColor: AppColors.divider,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(AppColors.teal),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Question ${_index + 1} of ${QuizContent.questions.length}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: AppColors.tealDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          context.loc(_current.id, _current.question),
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 16),
                        ..._current.options.asMap().entries.map(
                          (MapEntry<int, String> entry) {
                            final int i = entry.key;
                            final bool chosen = _selected == i;
                            final bool answered = _selected != null;
                            final bool isCorrect = i == _current.correctIndex;
                            Color border = AppColors.divider;
                            Color fill = theme.colorScheme.surface;
                            if (answered && isCorrect) {
                              border = AppColors.success;
                              fill = const Color(0xFFE7F7EE);
                            } else if (answered && chosen && !isCorrect) {
                              border = AppColors.danger;
                              fill = const Color(0xFFFFECEE);
                            }
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: CashoraCard(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                borderColor: border,
                                onTap: () => _submitAnswer(i),
                                child: Container(
                                  color: fill,
                                  child: Row(
                                    children: <Widget>[
                                      CircleAvatar(
                                        radius: 13,
                                        backgroundColor: answered && isCorrect
                                            ? AppColors.success
                                            : answered && chosen
                                                ? AppColors.danger
                                                : AppColors.sky,
                                        child: Text(
                                          String.fromCharCode(65 + i),
                                          style:
                                              theme.textTheme.labelSmall?.copyWith(
                                            color: answered &&
                                                    (isCorrect || chosen)
                                                ? AppColors.white
                                                : AppColors.navy,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          context.loc(
                                            '${_current.id}_opt_$i',
                                            entry.value,
                                          ),
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                      ),
                                      if (answered && isCorrect)
                                        const Icon(Icons.check_circle_rounded,
                                            color: AppColors.success),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        if (_selected != null) ...<Widget>[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.skyPale,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Text(
                              context.loc(
                                '${_current.id}_explain',
                                _current.explanation,
                              ),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.navy,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  CashoraButton(
                    label: _index + 1 >= QuizContent.questions.length
                        ? 'See Result'
                        : 'Next Question',
                    icon: Icons.arrow_forward_rounded,
                    expand: true,
                    onPressed: _selected == null ? null : _next,
                  ),
                ] else ...<Widget>[
                  CashoraCard(
                    tone: CashoraCardTone.navy,
                    child: Column(
                      children: <Widget>[
                        Icon(
                          _score >= 8
                              ? Icons.emoji_events_rounded
                              : Icons.school_rounded,
                          color: AppColors.tealLight,
                          size: 54,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Quiz Complete',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '$_score / ${QuizContent.questions.length} correct',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: AppColors.tealLight,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _score >= 8
                              ? 'Excellent! You are well prepared to use ATMs safely.'
                              : _score >= 5
                                  ? 'Good effort. Review the explanations and try again.'
                                  : 'Keep learning with the ATM Safety Guide, then retry.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  CashoraButton(
                    label: 'Retake Quiz',
                    icon: Icons.restart_alt_rounded,
                    expand: true,
                    onPressed: _restart,
                  ),
                  const SizedBox(height: 20),
                  Text('Answer Review', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  ...QuizContent.questions.asMap().entries.map(
                    (MapEntry<int, QuizQuestion> entry) {
                      final int i = entry.key;
                      final QuizQuestion q = entry.value;
                      final bool ok = _answers[i] == q.correctIndex;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: CashoraCard(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                ok
                                    ? Icons.check_circle_rounded
                                    : Icons.cancel_rounded,
                                color: ok ? AppColors.success : AppColors.danger,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Q${i + 1}. ${context.loc(q.id, q.question)}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
