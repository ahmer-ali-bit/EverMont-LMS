/// splash_screen.dart - Animated Splash Screen (Crash-Free & Figma Matched)
/// Feature: Auth
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _bgFade;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double> _footerFade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _bgFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeIn),
    );

    _logoScale = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 0.55, curve: Curves.easeIn),
    );

    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.45, 0.85, curve: Curves.easeOutCubic),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 0.85, curve: Curves.easeIn),
    );

    _footerFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
    );

    _controller.forward();

    Future.delayed(const Duration(milliseconds: 3400), () {
      if (mounted) context.go('/onboarding');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logoWidth = context.wp(72).clamp(200.0, 320.0);

    return Scaffold(
      backgroundColor: AppColors.primary900,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Background Image ──────────────────────────
          FadeTransition(
            opacity: _bgFade,
            child: Image.asset(
              'assets/images/splash background.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.primary900,
              ),
            ),
          ),

          // Dark Overlay
          FadeTransition(
            opacity: _bgFade,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primary900.withValues(alpha: 0.60),
                    AppColors.primary900.withValues(alpha: 0.10),
                    AppColors.primary900.withValues(alpha: 0.50),
                  ],
                ),
              ),
            ),
          ),

          // ── Content Layer (SliverFillRemaining allows Spacer safely) ──
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(6).clamp(16.0, 40.0),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: context.hp(10).clamp(30.0, 90.0)),

                        // LOGO (Upper Area)
                        FadeTransition(
                          opacity: _logoFade,
                          child: ScaleTransition(
                            scale: _logoScale,
                            child: Image.asset(
                              'assets/images/splash logo.png',
                              width: logoWidth,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.landscape_rounded,
                                size: logoWidth * 0.35,
                                color: AppColors.textInverse,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: context.hp(2.5).clamp(12.0, 28.0)),

                        // TAGLINE
                        FadeTransition(
                          opacity: _taglineFade,
                          child: SlideTransition(
                            position: _taglineSlide,
                            child: Text(
                              'Where Ideas Reach New Heights.',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.h2(
                                context,
                                color: AppColors.textInverse,
                                fontWeight: FontWeight.w500,
                              ).copyWith(
                                fontSize: context.sp(19).clamp(16.0, 22.0),
                                letterSpacing: 0.3,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ),

                        // Spacer safely pushes footer to bottom without infinite height error
                        const Spacer(),

                        // FOOTER (Glued to absolute bottom)
                        FadeTransition(
                          opacity: _footerFade,
                          child: Padding(
                            padding: EdgeInsets.only(
                              bottom: context.hp(3.5).clamp(20.0, 40.0),
                            ),
                            child: Text(
                              'Learning  •  Building  •  Growing',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.bodyMedium(
                                context,
                                color: AppColors.primary300,
                                fontWeight: FontWeight.w400,
                              ).copyWith(
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
