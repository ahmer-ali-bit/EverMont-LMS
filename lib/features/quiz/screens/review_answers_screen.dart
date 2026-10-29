import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/quiz_provider.dart';

class ReviewAnswersScreen extends StatelessWidget {
  final String quizId;
  const ReviewAnswersScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuizProvider>();
    final quiz = provider.quiz;
    final result = provider.result;

    if (quiz == null || result == null) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: Text('No review data available')),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBackHeader(title: 'Review Answers'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  // Summary Header Chip
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(3.5).clamp(10.0, 16.0)),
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
                            color: AppColors.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(
                                context.wp(2).clamp(6.0, 10.0)),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.assignment_turned_in_rounded,
                            color: AppColors.primary,
                            size: context.wp(4.5).clamp(16.0, 22.0),
                          ),
                        ),
                        SizedBox(width: context.wp(2.5).clamp(6.0, 10.0)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                quiz.title,
                                style: TextStyle(
                                  fontSize: context.sp(12).clamp(10.0, 15.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                  color: AppColors.textDark,
                                ),
                              ),
                              Text(
                                '${result.correctAnswers}/${result.totalQuestions} • ${result.percentage.toInt()}%',
                                style: TextStyle(
                                  fontSize: context.sp(10).clamp(8.0, 12.0),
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
                  SizedBox(height: context.hp(2).clamp(10.0, 16.0)),

                  // Questions & Answers List
                  Expanded(
                    child: ListView.builder(
                      itemCount: quiz.questions.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        final question = quiz.questions[index];
                        final selectedAnswerIndex =
                            provider.selectedAnswers[index];
                        final bool isCorrect =
                            selectedAnswerIndex == question.correctAnswerIndex;

                        final String userAnswerText =
                            selectedAnswerIndex != null
                                ? question.options[selectedAnswerIndex]
                                : 'Not answered';

                        final String correctAnswerText =
                            question.options[question.correctAnswerIndex];

                        return Container(
                          margin: EdgeInsets.only(
                              bottom: context.hp(1.5).clamp(10.0, 16.0)),
                          padding:
                              EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                                context.wp(3).clamp(10.0, 14.0)),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Q${index + 1}. ',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(13).clamp(11.0, 15.0),
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Poppins',
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      question.question,
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(13).clamp(11.0, 15.0),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Poppins',
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                      width: context.wp(2).clamp(4.0, 8.0)),
                                  Icon(
                                    isCorrect
                                        ? Icons.check_circle_rounded
                                        : Icons.cancel_rounded,
                                    color: isCorrect
                                        ? AppColors.success
                                        : AppColors.error,
                                    size: context.wp(5).clamp(18.0, 24.0),
                                  ),
                                ],
                              ),
                              SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                              // User Answer Display
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Your Answer: ',
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(11).clamp(9.0, 13.0),
                                        fontFamily: 'Inter',
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                    TextSpan(
                                      text: userAnswerText,
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(11).clamp(9.0, 13.0),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Inter',
                                        color: isCorrect
                                            ? AppColors.success
                                            : AppColors.error,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // If answer is wrong, display the correct answer below
                              if (!isCorrect) ...[
                                SizedBox(
                                    height: context.hp(0.3).clamp(2.0, 4.0)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Correct Answer: ',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(11).clamp(9.0, 13.0),
                                          fontFamily: 'Inter',
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                      TextSpan(
                                        text: correctAnswerText,
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(11).clamp(9.0, 13.0),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Inter',
                                          color: AppColors.success,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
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
