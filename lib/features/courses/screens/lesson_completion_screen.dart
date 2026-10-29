import 'dart:math';
import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LessonCompletionScreen extends StatelessWidget {
  final String courseId;
  final String moduleId;
  final String lessonId;

  const LessonCompletionScreen({
    super.key,
    required this.courseId,
    required this.moduleId,
    required this.lessonId,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final lesson = provider.currentLesson;
    final course = provider.selectedCourse;
    final nextLesson = provider.getNextLesson(courseId, moduleId, lessonId);

    final lessonTitle = lesson?.title ?? 'Lesson';

    // Check if entire course is now complete
    final isCourseComplete =
        course != null && course.status == CourseStatus.completed;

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
                  // ── Celebration Illustration ──
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Confetti dots
                      ..._generateConfettiDots(context),

                      // Green circle with checkmark
                      Container(
                        width: context.wp(32).clamp(120.0, 160.0),
                        height: context.wp(32).clamp(120.0, 160.0),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: context.wp(22).clamp(80.0, 110.0),
                            height: context.wp(22).clamp(80.0, 110.0),
                            decoration: const BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: context.wp(12).clamp(44.0, 60.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(4).clamp(20.0, 36.0)),

                  // ── Heading ──
                  Text(
                    'Lesson Completed!',
                    style: TextStyle(
                      fontSize: context.sp(24).clamp(20.0, 30.0),
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 12.0)),

                  // ── Subtitle ──
                  Text(
                    "Great job! You've completed\n'$lessonTitle'",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.sp(14).clamp(12.0, 18.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: context.hp(5).clamp(28.0, 48.0)),

                  // ── Primary Button: Continue to Next Lesson ──
                  if (isCourseComplete)
                    SizedBox(
                      width: double.infinity,
                      height: context.hp(6).clamp(46.0, 56.0),
                      child: ElevatedButton(
                        onPressed: () {
                          context.push('/courses/$courseId/completed');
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
                              Icons.workspace_premium_rounded,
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
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      height: context.hp(6).clamp(46.0, 56.0),
                      child: ElevatedButton(
                        onPressed: () {
                          if (nextLesson != null) {
                            provider.selectLesson(
                                courseId, moduleId, nextLesson.id);
                            context.pushReplacement(
                              '/courses/$courseId/modules/$moduleId/lessons/${nextLesson.id}',
                            );
                          } else {
                            context.push('/courses/$courseId/overview');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                context.wp(3).clamp(10.0, 14.0)),
                          ),
                        ),
                        child: Text(
                          nextLesson != null
                              ? 'Continue to Next Lesson'
                              : 'Back to Course',
                          style: TextStyle(
                            fontSize: context.sp(14).clamp(12.0, 18.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                  // ── Secondary Button: Back to Course ──
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton(
                      onPressed: () {
                        context.push('/courses/$courseId/overview');
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: Text(
                        'Back to Course',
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

  List<Widget> _generateConfettiDots(BuildContext context) {
    final random = Random(42); // Fixed seed for consistent layout
    final colors = [
      AppColors.gold,
      AppColors.coral,
      AppColors.teal,
      AppColors.primary,
      AppColors.success,
      Colors.purple.shade400,
      Colors.pink.shade400,
    ];
    final containerSize = context.wp(44).clamp(160.0, 220.0);

    return List.generate(16, (i) {
      final angle = (i / 16) * 2 * pi;
      final radius = containerSize * (0.35 + random.nextDouble() * 0.15);
      final dx = cos(angle) * radius;
      final dy = sin(angle) * radius;
      final size = context.wp(1.5).clamp(5.0, 10.0) +
          random.nextDouble() * context.wp(1.5).clamp(4.0, 8.0);

      final isCircle = random.nextBool();

      return Positioned(
        left: containerSize / 2 + dx - size / 2,
        top: containerSize / 2 + dy - size / 2,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: colors[i % colors.length],
            shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: isCircle ? null : BorderRadius.circular(size / 3),
          ),
        ),
      );
    });
  }
}
