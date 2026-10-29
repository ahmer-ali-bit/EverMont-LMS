import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../providers/quiz_provider.dart';

class QuizCompletedScreen extends StatelessWidget {
  final String quizId;
  const QuizCompletedScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuizProvider>();
    final result = provider.result;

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
                  Image.asset(
                    'assets/images/quiz completed.png',
                    height: context.hp(25).clamp(140.0, 200.0),
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.task_alt_rounded,
                      size: context.wp(24).clamp(80.0, 110.0),
                      color: AppColors.success,
                    ),
                  ),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                  Text(
                    'Quiz Completed!',
                    style: TextStyle(
                      fontSize: context.sp(22).clamp(18.0, 26.0),
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                  if (result != null) ...[
                    Text(
                      'You scored ${result.correctAnswers} out of ${result.totalQuestions}',
                      style: TextStyle(
                        fontSize: context.sp(14).clamp(12.0, 16.0),
                        fontFamily: 'Inter',
                        color: AppColors.textMedium,
                      ),
                    ),
                    SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                    Text(
                      '${result.percentage.toInt()}%',
                      style: TextStyle(
                        fontSize: context.sp(36).clamp(28.0, 44.0),
                        fontWeight: FontWeight.w800,
                        fontFamily: 'Poppins',
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                  SizedBox(height: context.hp(4).clamp(24.0, 36.0)),

                  // Buttons
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () {
                        context.pushReplacement('/quiz/$quizId/result');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: Text(
                        'View Result',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 17.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton(
                      onPressed: () => context.go('/quizzes'),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: Text(
                        'Back to Quizzes',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 17.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.primary,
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
