import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final internship = context.watch<InternshipProvider>().internship;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: internship == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(5).clamp(16.0, 24.0),
                  vertical: context.hp(1).clamp(8.0, 16.0),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AppBackHeader(title: 'Performance'),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                        // Overall Performance Card
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(
                            context.wp(4).clamp(14.0, 20.0),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                              context.wp(3.5).clamp(12.0, 16.0),
                            ),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Overall Performance',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: context.sp(14).clamp(13.0, 17.0),
                                  color: AppColors.textDark,
                                ),
                              ),
                              SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                              // Ring
                              SizedBox(
                                width: context.wp(42).clamp(140.0, 180.0),
                                height: context.wp(42).clamp(140.0, 180.0),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: context.wp(42).clamp(140.0, 180.0),
                                      height:
                                          context.wp(42).clamp(140.0, 180.0),
                                      child: CircularProgressIndicator(
                                        value: internship.overallPerformance,
                                        strokeWidth: 12,
                                        backgroundColor: AppColors.border,
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                          AppColors.primary,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '${(internship.overallPerformance * 100).toInt()}%',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w700,
                                            fontSize: context
                                                .sp(24)
                                                .clamp(20.0, 30.0),
                                            color: AppColors.primary,
                                          ),
                                        ),
                                        SizedBox(
                                          height: context
                                              .hp(0.3)
                                              .clamp(2.0, 4.0),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: context
                                                .wp(2.5)
                                                .clamp(8.0, 10.0),
                                            vertical: context
                                                .hp(0.3)
                                                .clamp(2.0, 4.0),
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.success
                                                .withValues(alpha: 0.12),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            internship.performanceLabel,
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight.w600,
                                              fontSize: context
                                                  .sp(10)
                                                  .clamp(9.0, 12.0),
                                              color: AppColors.success,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        // Skills Performance
                        Text(
                          'Skills Performance',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        ...internship.skills.map(
                          (skill) => _SkillBar(skill: skill),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        // Achievements
                        Text(
                          'Achievements',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        ...internship.achievements.map(
                          (ach) => _AchievementCard(achievement: ach),
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  final SkillPerformance skill;

  const _SkillBar({required this.skill});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(1.2).clamp(8.0, 12.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skill.skillName,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  fontSize: context.sp(12).clamp(11.0, 14.0),
                  color: AppColors.textDark,
                ),
              ),
              Text(
                '${(skill.score * 100).toInt()}%',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(12).clamp(11.0, 14.0),
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.5).clamp(3.0, 6.0)),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: skill.score),
            duration: const Duration(milliseconds: 800),
            builder: (context, val, _) => ProgressIndicatorBar(
              progress: val,
              activeColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final Achievement achievement;

  const _AchievementCard({required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
      padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: context.wp(10).clamp(36.0, 44.0),
            height: context.wp(10).clamp(36.0, 44.0),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.star_rounded,
              color: AppColors.gold,
              size: context.wp(6).clamp(20.0, 26.0),
            ),
          ),
          SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(13).clamp(12.0, 15.0),
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: context.hp(0.2).clamp(2.0, 4.0)),
                Text(
                  achievement.description,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: context.sp(11).clamp(10.0, 13.0),
                    color: AppColors.textMedium,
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