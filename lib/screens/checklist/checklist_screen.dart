import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/checklist_content.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final ProgressService _progress = ProgressService.instance;
  late String _selectedId = ChecklistContent.categories.first.id;

  ChecklistCategory get _selected =>
      ChecklistContent.categories.firstWhere(
        (ChecklistCategory c) => c.id == _selectedId,
        orElse: () => ChecklistContent.categories.first,
      );

  List<bool> _stateFor(ChecklistCategory category) {
    final List<bool> saved = _progress.checklistStates[category.id] ?? <bool>[];
    if (saved.length == category.items.length) return saved;
    return List<bool>.filled(category.items.length, false);
  }

  int _checkedCount(ChecklistCategory category) =>
      _stateFor(category).where((bool e) => e).length;

  int get _totalItems => ChecklistContent.categories
      .fold<int>(0, (int sum, ChecklistCategory c) => sum + c.items.length);

  int get _totalChecked => ChecklistContent.categories
      .fold<int>(0, (int sum, ChecklistCategory c) => sum + _checkedCount(c));

  int get _overallPercent =>
      _totalItems == 0 ? 0 : (_totalChecked * 100 / _totalItems).round();

  Future<void> _toggle(ChecklistCategory category, int index, bool? value) async {
    final List<bool> state = _stateFor(category);
    state[index] = value ?? false;
    await _progress.saveChecklist(category.id, state);
  }

  Future<void> _resetCategory(ChecklistCategory category) async {
    await _progress.saveChecklist(
      category.id,
      List<bool>.filled(category.items.length, false),
    );
    if (mounted) context.showSnack('${category.title} checklist reset');
  }

  Future<void> _resetAll() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Reset all checklists?'),
        content: const Text(
          'This will clear all checklist ticks saved on this device.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    for (final ChecklistCategory category in ChecklistContent.categories) {
      await _progress.saveChecklist(
        category.id,
        List<bool>.filled(category.items.length, false),
      );
    }
    if (mounted) context.showSnack('All checklists reset');
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ChecklistCategory category = _selected;
    final List<bool> state = _stateFor(category);
    final int checked = state.where((bool e) => e).length;
    final int percent = state.isEmpty ? 0 : (checked * 100 / state.length).round();

    return Scaffold(
      body: ListenableBuilder(
        listenable: _progress.revision,
        builder: (BuildContext context, Widget? child) => CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: CashoraGradientHeader(
                title: 'ATM Safety Checklist',
                subtitle: 'Build safe habits step by step',
                illustration: const CashoraIllustration(
                  type: CashoraIllustrationType.checklist,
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
                    tone: CashoraCardTone.navy,
                    child: Row(
                      children: <Widget>[
                        SizedBox(
                          width: 66,
                          height: 66,
                          child: Stack(
                            alignment: Alignment.center,
                            children: <Widget>[
                              CircularProgressIndicator(
                                value: _overallPercent / 100,
                                backgroundColor:
                                    AppColors.white.withValues(alpha: 0.14),
                                valueColor:
                                    const AlwaysStoppedAnimation<Color>(
                                        AppColors.tealLight),
                                strokeWidth: 7,
                              ),
                              Text(
                                '$_overallPercent%',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Overall Readiness',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$_totalChecked of $_totalItems safety habits checked',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.lightBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: ChecklistContent.categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (BuildContext context, int index) {
                        final ChecklistCategory item =
                            ChecklistContent.categories[index];
                        final bool selected = item.id == _selectedId;
                        return ChoiceChip(
                          label: Text(context.loc('${item.id}_title', item.title)),
                          selected: selected,
                          showCheckmark: false,
                          selectedColor: AppColors.teal,
                          labelStyle: TextStyle(
                            color: selected ? AppColors.white : AppColors.navy,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                          backgroundColor: theme.colorScheme.surface,
                          side: BorderSide(color: AppColors.divider),
                          onSelected: (_) =>
                              setState(() => _selectedId = item.id),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Icon(category.icon,
                                color: AppColors.tealDark, size: 22),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                context.loc('${category.id}_title', category.title),
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            TextButton(
                              onPressed: () => _resetCategory(category),
                              child: const Text('Reset'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.loc('${category.id}_subtitle', category.subtitle),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.68),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(99),
                                child: LinearProgressIndicator(
                                  value: percent / 100,
                                  minHeight: 8,
                                  backgroundColor: AppColors.divider,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                          AppColors.teal),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '$percent%',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: AppColors.tealDark,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...category.items.asMap().entries.map(
                    (MapEntry<int, ChecklistItem> entry) {
                      final int index = entry.key;
                      final ChecklistItem item = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: CashoraCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          child: Material(
                            type: MaterialType.transparency,
                            borderRadius: BorderRadius.circular(
                                AppSpacing.radiusLg),
                            child: CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              value: state[index],
                              activeColor: AppColors.teal,
                              checkboxShape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              controlAffinity:
                                  ListTileControlAffinity.leading,
                              title: Text(
                                context.loc(item.id, item.text),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  decoration: state[index]
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              subtitle: item.detail == null
                                  ? null
                                  : Text(
                                      context.loc(
                                        '${item.id}_detail',
                                        item.detail!,
                                      ),
                                      style: theme.textTheme.bodySmall,
                                    ),
                              onChanged: (bool? value) =>
                                  _toggle(category, index, value),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  CashoraButton(
                    label: 'Reset All Checklists',
                    icon: Icons.restart_alt_rounded,
                    type: CashoraButtonStyleType.outlined,
                    expand: true,
                    onPressed: _resetAll,
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
