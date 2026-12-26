import 'package:material_ui/material_ui.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/guide_content.dart';
import '../../data/models/content_item.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class GuideDetailScreen extends StatefulWidget {
  const GuideDetailScreen({super.key, required this.guideId});

  final String guideId;

  @override
  State<GuideDetailScreen> createState() => _GuideDetailScreenState();
}

class _GuideDetailScreenState extends State<GuideDetailScreen> {
  @override
  void initState() {
    super.initState();
    ProgressService.instance.recordView(widget.guideId);
  }

  @override
  Widget build(BuildContext context) {
    final ContentItem? guide = GuideContent.byId(widget.guideId);
    if (guide == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Guide')),
        body: Center(
          child: CashoraButton(
            label: 'Go Back',
            icon: Icons.arrow_back_rounded,
            onPressed: () => context.pop(),
          ),
        ),
      );
    }

    final ThemeData theme = Theme.of(context);
    final ProgressService progress = ProgressService.instance;
    final int index = GuideContent.guides.indexWhere((ContentItem g) => g.id == guide.id);
    final ContentItem? nextGuide = index < GuideContent.guides.length - 1
        ? GuideContent.guides[index + 1]
        : null;

    return Scaffold(
      body: ListenableBuilder(
        listenable: progress.revision,
        builder: (BuildContext context, Widget? child) => CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: CashoraGradientHeader(
                title: context.loc(guide.id, guide.title),
                subtitle: guide.category,
                illustration:
                    CashoraIllustration(type: guide.illustration, size: 74),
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
                        child: StatusPill(
                          label: progress.completedLessons.contains(guide.id)
                              ? 'Completed'
                              : 'Lesson ${index + 1} of ${GuideContent.guides.length}',
                          icon: progress.completedLessons.contains(guide.id)
                              ? Icons.check_circle_rounded
                              : Icons.menu_book_rounded,
                          color: progress.completedLessons.contains(guide.id)
                              ? AppColors.success
                              : AppColors.teal,
                        ),
                      ),
                      IconButton(
                        tooltip: progress.bookmarks.contains(guide.id)
                            ? 'Remove bookmark'
                            : 'Bookmark this guide',
                        icon: Icon(
                          progress.bookmarks.contains(guide.id)
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: progress.bookmarks.contains(guide.id)
                              ? AppColors.teal
                              : AppColors.slateLight,
                        ),
                        onPressed: () => progress.toggleBookmark(guide.id),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  CashoraCard(
                    tone: CashoraCardTone.sky,
                    child: Text(
                      context.loc('${guide.id}_summary', guide.summary),
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const SectionHeader(
                    title: 'In This Guide',
                    icon: Icons.format_list_bulleted_rounded,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...guide.sections.map(
                    (ContentSection section) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: CashoraCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              context.loc(section.id, section.heading),
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.loc('${section.id}_body', section.body),
                              style: theme.textTheme.bodyMedium,
                            ),
                            if (section.example != null) ...<Widget>[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.teal.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Icon(Icons.lightbulb_outline_rounded,
                                        size: 18, color: AppColors.tealDark),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        context.loc(
                                          '${section.id}_example',
                                          section.example!,
                                        ),
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            if (section.warning != null) ...<Widget>[
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.warning.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Icon(Icons.warning_amber_rounded,
                                        size: 18, color: AppColors.warning),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        context.loc(
                                          '${section.id}_warning',
                                          section.warning!,
                                        ),
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const SectionHeader(
                    title: 'Quick Takeaways',
                    icon: Icons.checklist_rounded,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  CashoraCard(
                    child: Column(
                      children: guide.tips.asMap().entries.map(
                        (MapEntry<int, String> entry) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Icon(Icons.check_circle_rounded,
                                  size: 18, color: AppColors.teal),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  context.loc(
                                    '${guide.id}_tip_${entry.key}',
                                    entry.value,
                                  ),
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ).toList(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  CashoraButton(
                    label: progress.completedLessons.contains(guide.id)
                        ? 'Lesson Completed'
                        : 'Mark as Learned',
                    icon: Icons.task_alt_rounded,
                    expand: true,
                    onPressed: progress.completedLessons.contains(guide.id)
                        ? null
                        : () async {
                            await progress.markLessonCompleted(guide.id);
                            if (context.mounted) {
                              context.showSnack('Lesson marked as learned');
                            }
                          },
                  ),
                  if (nextGuide != null) ...<Widget>[
                    const SizedBox(height: 12),
                    CashoraButton(
                      label: 'Next: ${context.loc(nextGuide.id, nextGuide.title)}',
                      icon: Icons.arrow_forward_rounded,
                      type: CashoraButtonStyleType.outlined,
                      expand: true,
                      onPressed: () => Navigator.of(context).pushReplacementNamed(
                        AppRoutes.guideDetail,
                        arguments: nextGuide.id,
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
