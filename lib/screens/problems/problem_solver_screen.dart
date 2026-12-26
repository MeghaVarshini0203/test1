import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/problem_solver_content.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class ProblemSolverScreen extends StatefulWidget {
  const ProblemSolverScreen({super.key});

  @override
  State<ProblemSolverScreen> createState() => _ProblemSolverScreenState();
}

class _ProblemSolverScreenState extends State<ProblemSolverScreen> {
  final ProgressService _progress = ProgressService.instance;
  late String _selectedId = ProblemSolverContent.problems.first.id;
  final TextEditingController _noteController = TextEditingController();

  ProblemType get _selected => ProblemSolverContent.problems.firstWhere(
        (ProblemType p) => p.id == _selectedId,
        orElse: () => ProblemSolverContent.problems.first,
      );

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveCase() async {
    final String note = _noteController.text.trim();
    if (note.isEmpty) {
      context.showSnack('Add a short note before saving');
      return;
    }
    await _progress.logProblemCase(_selected.id, note);
    _noteController.clear();
    if (mounted) context.showSnack('Case note saved on this device');
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ProblemType problem = _selected;

    return Scaffold(
      body: ListenableBuilder(
        listenable: _progress.revision,
        builder: (BuildContext context, Widget? child) => CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: CashoraGradientHeader(
                title: 'Transaction Problem Solver',
                subtitle: 'Calm, step-by-step guidance',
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
                  Text('What went wrong?', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    'Choose a situation to see safe actions.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: 0.68),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 86,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: ProblemSolverContent.problems.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (BuildContext context, int index) {
                        final ProblemType item =
                            ProblemSolverContent.problems[index];
                        final bool active = item.id == _selectedId;
                        return SizedBox(
                          width: 148,
                          child: CashoraCard(
                            padding: const EdgeInsets.all(12),
                            tone: active
                                ? CashoraCardTone.navy
                                : CashoraCardTone.neutral,
                            onTap: () =>
                                setState(() => _selectedId = item.id),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(item.icon,
                                    color: active
                                        ? AppColors.tealLight
                                        : AppColors.tealDark,
                                    size: 20),
                                const SizedBox(height: 4),
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: active
                                        ? AppColors.white
                                        : AppColors.navy,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  CashoraCard(
                    tone: CashoraCardTone.warning,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const Icon(Icons.priority_high_rounded,
                                color: AppColors.warning),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Do this first',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          context.loc(
                              '${problem.id}_first', problem.immediateAction),
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          context.loc('${problem.id}_title', problem.title),
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.loc(
                              '${problem.id}_hint', problem.shortHint),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.68),
                          ),
                        ),
                        const SizedBox(height: 14),
                        ...problem.steps.asMap().entries.map(
                          (MapEntry<int, String> entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                CircleAvatar(
                                  radius: 13,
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
                                      '${problem.id}_step_${entry.key}',
                                      entry.value,
                                    ),
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  CashoraCard(
                    tone: CashoraCardTone.sky,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('If Still Unresolved',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(color: AppColors.navy)),
                        const SizedBox(height: 6),
                        Text(
                          context.loc(
                              '${problem.id}_escalation', problem.escalation),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.navy,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Use only the official helpline printed on your card or inside your bank app. Never call numbers posted on an ATM.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.slate,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('Save a Personal Case Note',
                            style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          'Stored only on this device. Do not write PINs or full card numbers.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.68),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _noteController,
                          minLines: 2,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            hintText: 'ATM location, date, reference number...',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 10),
                        CashoraButton(
                          label: 'Save Note',
                          icon: Icons.save_outlined,
                          expand: true,
                          onPressed: _saveCase,
                        ),
                      ],
                    ),
                  ),
                  if (_progress.problemCases.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 16),
                    Text(
                      'Saved Notes (${_progress.problemCases.length})',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ..._progress.problemCases.take(3).map(
                      (Map<String, dynamic> entry) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: CashoraCard(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            '${entry['note']}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ),
                    ),
                  ],
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
