import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/context_extensions.dart';
import '../../widgets/cashora_button.dart';
import '../../widgets/cashora_card.dart';
import '../../widgets/cashora_gradient_header.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';
import '../../widgets/section_header.dart';

class FoundationHomeScreen extends StatelessWidget {
  const FoundationHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: CashoraGradientHeader(
              title: AppConstants.appName,
              subtitle: AppConstants.tagline,
              height: 240,
              illustration: const CashoraIllustration(
                type: CashoraIllustrationType.shield,
                size: 104,
              ),
              trailing: const StatusPill(
                label: 'ATM Safety Guide',
                icon: Icons.verified_user_rounded,
                color: AppColors.tealLight,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                const SizedBox(height: AppSpacing.lg),
                CashoraCard(
                  tone: CashoraCardTone.sky,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Learn Safely', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                        AppConstants.educationalNotice,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      CashoraButton(
                        label: 'Explore Safety Basics',
                        icon: Icons.arrow_forward_rounded,
                        expand: true,
                        onPressed: () => context.showSnack('Safety guides are coming next'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionHeader(
                  title: 'Design System Ready',
                  subtitle: 'Material Design 3 • Navy, Teal & Light Blue',
                  icon: Icons.palette_rounded,
                ),
                const SizedBox(height: AppSpacing.md),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.15,
                  children: const <Widget>[
                    _DesignTile(
                      icon: Icons.menu_book_rounded,
                      label: 'Safety Guides',
                      type: CashoraIllustrationType.atm,
                    ),
                    _DesignTile(
                      icon: Icons.gpp_maybe_rounded,
                      label: 'Fraud Awareness',
                      type: CashoraIllustrationType.fraud,
                    ),
                    _DesignTile(
                      icon: Icons.fact_check_rounded,
                      label: 'Checklists',
                      type: CashoraIllustrationType.checklist,
                    ),
                    _DesignTile(
                      icon: Icons.quiz_rounded,
                      label: 'Quiz & Practice',
                      type: CashoraIllustrationType.quiz,
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _DesignTile extends StatelessWidget {
  const _DesignTile({
    required this.icon,
    required this.label,
    required this.type,
  });

  final IconData icon;
  final String label;
  final CashoraIllustrationType type;

  @override
  Widget build(BuildContext context) {
    return CashoraCard(
      onTap: () => context.showSnack(label),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, color: AppColors.teal, size: 20),
              const Spacer(),
              CashoraIllustration(type: type, size: 44),
            ],
          ),
          const Spacer(),
          Text(label, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
