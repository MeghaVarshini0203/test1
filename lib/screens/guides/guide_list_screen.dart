import 'package:material_ui/material_ui.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../data/content/guide_content.dart';
import '../../data/models/content_item.dart';
import '../../services/progress_service.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class GuideListScreen extends StatelessWidget {
  const GuideListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ProgressService progress = ProgressService.instance;
    final List<ContentItem> guides = GuideContent.guides;
    final int done = guides
        .where((ContentItem g) => progress.completedLessons.contains(g.id))
        .length;

    return Scaffold(
      body: ListenableBuilder(
        listenable: progress.revision,
        builder: (BuildContext context, Widget? child) => CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: CashoraGradientHeader(
                title: 'ATM Safety Guides',
                subtitle: '8 lessons for safer transactions',
                illustration: const CashoraIllustration(
                  type: CashoraIllustrationType.atm,
                  size: 76,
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '$done of ${guides.length} lessons completed',
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: done / guides.length,
                            minHeight: 8,
                            backgroundColor: AppColors.divider,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.teal),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const SectionHeader(
                    title: 'All Lessons',
                    subtitle: 'Tap a lesson to read the full guide',
                    icon: Icons.menu_book_rounded,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...guides.asMap().entries.map(
                    (MapEntry<int, ContentItem> entry) {
                      final int index = entry.key;
                      final ContentItem guide = entry.value;
                      final bool completed =
                          progress.completedLessons.contains(guide.id);
                      final bool bookmarked =
                          progress.bookmarks.contains(guide.id);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CashoraCard(
                          onTap: () => context.push(
                            AppRoutes.guideDetail,
                            arguments: guide.id,
                          ),
                          child: Row(
                            children: <Widget>[
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.teal.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(guide.icon,
                                    color: AppColors.tealDark, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      '${index + 1}. ${context.loc(guide.id, guide.title)}',
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      context.loc('${guide.id}_summary', guide.summary),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.7),
                                      ),
                                    ),
                                    if (completed) ...<Widget>[
                                      const SizedBox(height: 6),
                                      const StatusPill(
                                        label: 'Completed',
                                        icon: Icons.check_circle_rounded,
                                        color: AppColors.success,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark',
                                icon: Icon(
                                  bookmarked
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  color: bookmarked
                                      ? AppColors.teal
                                      : AppColors.slateLight,
                                ),
                                onPressed: () =>
                                    progress.toggleBookmark(guide.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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
