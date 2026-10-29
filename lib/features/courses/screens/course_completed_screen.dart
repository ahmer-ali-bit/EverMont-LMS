import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CourseCompletedScreen extends StatelessWidget {
  final String courseId;
  const CourseCompletedScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(6).clamp(20.0, 32.0),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Course Completed Image ──
                  Image.asset(
                    'assets/images/course completed.png',
                    width: context.wp(60).clamp(200.0, 280.0),
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: context.hp(4).clamp(20.0, 36.0)),

                  // ── Heading ──
                  Text(
                    'Course Completed!',
                    style: TextStyle(
                      fontSize: context.sp(26).clamp(22.0, 32.0),
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 12.0)),

                  // ── Subtitle ──
                  Text(
                    'Congratulations! You have successfully\ncompleted all modules and lessons.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.sp(14).clamp(12.0, 18.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: context.hp(4).clamp(20.0, 36.0)),

                  // ── Certificate Card ──
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.gold.withValues(alpha: 0.12),
                          AppColors.gold.withValues(alpha: 0.04),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 16.0)),
                      border: Border.all(
                        color: AppColors.gold.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.workspace_premium_rounded,
                          color: AppColors.gold,
                          size: context.wp(10).clamp(36.0, 48.0),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        Text(
                          'Your Certificate is Ready',
                          style: TextStyle(
                            fontSize: context.sp(15).clamp(13.0, 19.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.5).clamp(2.0, 4.0)),
                        Text(
                          'Download and share your achievement',
                          style: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 15.0),
                            fontFamily: 'Inter',
                            color: AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(4).clamp(20.0, 36.0)),

                  // ── Primary Button: View Certificate ──
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () {
                        context.push('/certificates');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.download_rounded,
                            color: Colors.white,
                            size: context.wp(5).clamp(18.0, 24.0),
                          ),
                          SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                          Text(
                            'View Certificate',
                            style: TextStyle(
                              fontSize: context.sp(14).clamp(12.0, 18.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                  // ── Secondary Button: Back to Courses ──
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton(
                      onPressed: () {
                        context.go('/courses');
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: Text(
                        'Back to Courses',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 18.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textMedium,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
