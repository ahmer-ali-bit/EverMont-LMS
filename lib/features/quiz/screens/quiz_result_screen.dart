import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/quiz_provider.dart';

class QuizResultScreen extends StatelessWidget {
  final String quizId;
  const QuizResultScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuizProvider>();
    final result = provider.result;
    final quiz = provider.quiz;

    if (result == null) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: Text('No results available')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.wp(5).clamp(16.0, 24.0),
            vertical: context.hp(1).clamp(8.0, 16.0),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                children: [
                  const AppBackHeader(title: 'Quiz Result'),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: context.hp(2).clamp(10.0, 20.0)),
                          Icon(
                            Icons.emoji_events_rounded,
                            color: AppColors.gold,
                            size: context.wp(20).clamp(64.0, 90.0),
                          ),
                          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                          Text(
                            'Congratulations!',
                            style: TextStyle(
                              fontSize: context.sp(22).clamp(18.0, 26.0),
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(0.5).clamp(3.0, 6.0)),
                          Text(
                            'You have completed the quiz successfully.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              fontFamily: 'Inter',
                              color: AppColors.textMedium,
                            ),
                          ),
                          SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                          // Quiz Info Box
                          if (quiz != null) ...[
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(
                                  context.wp(3.5).clamp(10.0, 16.0)),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(
                                    context.wp(3).clamp(10.0, 14.0)),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: context.wp(9).clamp(32.0, 40.0),
                                    height: context.wp(9).clamp(32.0, 40.0),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary
                                          .withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(
                                          context.wp(2).clamp(6.0, 10.0)),
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.quiz_rounded,
                                      color: AppColors.primary,
                                      size: context.wp(4.5).clamp(16.0, 22.0),
                                    ),
                                  ),
                                  SizedBox(
                                      width: context.wp(2.5).clamp(6.0, 10.0)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          quiz.title,
                                          style: TextStyle(
                                            fontSize: context
                                                .sp(12)
                                                .clamp(10.0, 15.0),
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Poppins',
                                            color: AppColors.textDark,
                                          ),
                                        ),
                                        Text(
                                          quiz.courseName,
                                          style: TextStyle(
                                            fontSize:
                                                context.sp(10).clamp(8.0, 12.0),
                                            fontFamily: 'Inter',
                                            color: AppColors.textLight,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),
                          ],

                          // Score Cards Row
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: context.hp(2).clamp(12.0, 18.0),
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(
                                        context.wp(3).clamp(10.0, 14.0)),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        '${result.correctAnswers}/${result.totalQuestions}',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(22).clamp(18.0, 28.0),
                                          fontWeight: FontWeight.w700,
                                          fontFamily: 'Poppins',
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                      SizedBox(
                                          height:
                                              context.hp(0.3).clamp(2.0, 4.0)),
                                      Text(
                                        'Correct Answers',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(11).clamp(9.0, 13.0),
                                          fontFamily: 'Inter',
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: context.wp(3).clamp(10.0, 16.0)),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: context.hp(2).clamp(12.0, 18.0),
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(
                                        context.wp(3).clamp(10.0, 14.0)),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        '${result.percentage.toInt()}%',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(22).clamp(18.0, 28.0),
                                          fontWeight: FontWeight.w700,
                                          fontFamily: 'Poppins',
                                          color: AppColors.primary,
                                        ),
                                      ),
                                      SizedBox(
                                          height:
                                              context.hp(0.3).clamp(2.0, 4.0)),
                                      Text(
                                        'Your Score',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(11).clamp(9.0, 13.0),
                                          fontFamily: 'Inter',
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(3.5).clamp(20.0, 32.0)),

                          // Action Buttons
                          SizedBox(
                            width: double.infinity,
                            height: context.hp(6).clamp(46.0, 56.0),
                            child: OutlinedButton(
                              onPressed: () {
                                context.push('/quiz/$quizId/review');
                              },
                              style: OutlinedButton.styleFrom(
                                side:
                                    const BorderSide(color: AppColors.primary),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      context.wp(3).clamp(10.0, 14.0)),
                                ),
                              ),
                              child: Text(
                                'View Answers',
                                style: TextStyle(
                                  fontSize: context.sp(14).clamp(12.0, 17.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                          SizedBox(
                            width: double.infinity,
                            height: context.hp(6).clamp(46.0, 56.0),
                            child: ElevatedButton(
                              onPressed: () => context.go('/quizzes'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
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
                                  color: Colors.white,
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
          ),
        ),
      ),
    );
  }
}
