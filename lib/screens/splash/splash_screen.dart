import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/storage/storage_service.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/illustrations/cashora_illustrations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _fade;
  late final Animation<double> _slide;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.elasticOut),
    );
    _fade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.7, curve: Curves.easeOut),
    );
    _slide = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.8, curve: Curves.easeOutCubic),
    );
    _controller.forward();
    _controller.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed && !_navigated) {
        _navigate();
      }
    });
  }

  void _navigate() {
    if (_navigated || !mounted) return;
    _navigated = true;
    final bool completed =
        StorageService.instance.getBool('onboarding_completed');
    Navigator.of(context).pushReplacementNamed(
      completed ? AppRoutes.home : AppRoutes.onboarding,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, Widget? child) {
          final double pulse = math.sin(_controller.value * math.pi * 4) * 6;
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[
                  AppColors.navyDeep,
                  AppColors.navy,
                  AppColors.navySoft,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Stack(
                children: <Widget>[
                  Positioned(
                    top: -80 + pulse,
                    right: -70,
                    child: _glowCircle(240, AppColors.teal.withValues(alpha: 0.18)),
                  ),
                  Positioned(
                    bottom: -100 - pulse,
                    left: -90,
                    child: _glowCircle(280, AppColors.lightBlue.withValues(alpha: 0.13)),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.55, end: 1.0)
                              .animate(_logoScale),
                          child: FadeTransition(
                            opacity: _logoScale,
                            child: Container(
                              padding: const EdgeInsets.all(26),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.white.withValues(alpha: 0.07),
                                border: Border.all(
                                  color: AppColors.white.withValues(alpha: 0.16),
                                  width: 1.5,
                                ),
                              ),
                              child: const CashoraIllustration(
                                type: CashoraIllustrationType.shield,
                                size: 148,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        FadeTransition(
                          opacity: _fade,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.25),
                              end: Offset.zero,
                            ).animate(_slide),
                            child: Column(
                              children: <Widget>[
                                Text(
                                  AppConstants.appName,
                                  style: theme.textTheme.displayMedium?.copyWith(
                                    color: AppColors.white,
                                    letterSpacing: 2.5,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  AppConstants.tagline,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: AppColors.tealLight,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.pageHorizontal,
                    right: AppSpacing.pageHorizontal,
                    bottom: 44,
                    child: FadeTransition(
                      opacity: _fade,
                      child: Column(
                        children: <Widget>[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: LinearProgressIndicator(
                              value: _controller.value,
                              minHeight: 4,
                              backgroundColor:
                                  AppColors.white.withValues(alpha: 0.14),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.teal,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'ATM Safety Education',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.white.withValues(alpha: 0.62),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _glowCircle(double diameter, Color color) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
