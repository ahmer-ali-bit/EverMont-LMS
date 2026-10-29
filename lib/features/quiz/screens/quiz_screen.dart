import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../providers/quiz_provider.dart';

class QuizScreen extends StatefulWidget {
  final String quizId;
  const QuizScreen({super.key, required this.quizId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizProvider>().loadQuiz(widget.quizId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuizProvider>();

    // 🟢 AUTO-REDIRECT WHEN TIMER EXPIRES
    if (provider.timerExpired) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.pushReplacement('/quiz/${widget.quizId}/completed');
        }
      });
    }

    if (provider.isLoading || provider.quiz == null) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final isLowTime = provider.remainingTime.inSeconds <= 60;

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
                  // Top Header with Timer Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppBackHeader(title: provider.quiz!.title),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(3).clamp(8.0, 12.0),
                          vertical: context.hp(0.6).clamp(4.0, 8.0),
                        ),
                        decoration: BoxDecoration(
                          color: isLowTime
                              ? AppColors.error.withValues(alpha: 0.1)
                              : AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(
                              context.wp(4).clamp(12.0, 20.0)),
                          border: Border.all(
                            color: isLowTime
                                ? AppColors.error.withValues(alpha: 0.3)
                                : AppColors.primary.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.timer_outlined,
                              size: context.wp(4).clamp(14.0, 18.0),
                              color: isLowTime
                                  ? AppColors.error
                                  : AppColors.primary,
                            ),
                            SizedBox(width: context.wp(1).clamp(4.0, 6.0)),
                            Text(
                              provider.formattedRemainingTime,
                              style: TextStyle(
                                fontSize: context.sp(11).clamp(9.0, 13.0),
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Inter',
                                color: isLowTime
                                    ? AppColors.error
                                    : AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  // Question Counter & Progress Bar
                  Text(
                    'Question ${provider.currentQuestionIndex + 1} of ${provider.quiz!.questions.length}',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontFamily: 'Inter',
                      color: AppColors.textMedium,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                  ProgressIndicatorBar(
                    progress: provider.progressValue,
                    activeColor: AppColors.primary,
                    height: context.hp(0.8).clamp(5.0, 8.0),
                  ),
                  SizedBox(height: context.hp(3).clamp(16.0, 28.0)),

                  // Current Question Text
                  Text(
                    provider.currentQuestion!.question,
                    style: TextStyle(
                      fontSize: context.sp(15).clamp(13.0, 19.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      height: 1.4,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 24.0)),

                  // Options List
                  Expanded(
                    child: ListView.builder(
                      itemCount: provider.currentQuestion!.options.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        final isSelected = provider.selectedAnswers[
                                provider.currentQuestionIndex] ==
                            index;

                        return GestureDetector(
                          onTap: () => provider.selectAnswer(index),
                          child: Container(
                            width: double.infinity,
                            margin: EdgeInsets.only(
                                bottom: context.hp(1.2).clamp(8.0, 14.0)),
                            padding: EdgeInsets.symmetric(
                              horizontal: context.wp(4).clamp(12.0, 18.0),
                              vertical: context.hp(1.5).clamp(10.0, 16.0),
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary.withValues(alpha: 0.06)
                                  : AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                  context.wp(3).clamp(10.0, 14.0)),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                                width: isSelected ? 1.8 : 1.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: context.wp(5.5).clamp(20.0, 26.0),
                                  height: context.wp(5.5).clamp(20.0, 26.0),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.textLight,
                                      width: 2,
                                    ),
                                    color: isSelected
                                        ? AppColors.primary
                                        : Colors.transparent,
                                  ),
                                  alignment: Alignment.center,
                                  child: isSelected
                                      ? Icon(
                                          Icons.check_rounded,
                                          color: Colors.white,
                                          size:
                                              context.wp(3.5).clamp(12.0, 16.0),
                                        )
                                      : null,
                                ),
                                SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                                Expanded(
                                  child: Text(
                                    provider.currentQuestion!.options[index],
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(13).clamp(11.0, 15.0),
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      fontFamily: 'Inter',
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.textDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Bottom Action Buttons (Previous & Next/Submit)
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: context.hp(5.5).clamp(42.0, 52.0),
                          child: OutlinedButton(
                            onPressed: provider.isFirstQuestion
                                ? null
                                : provider.previousQuestion,
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: provider.isFirstQuestion
                                    ? AppColors.border
                                    : AppColors.primary,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    context.wp(3).clamp(10.0, 14.0)),
                              ),
                            ),
                            child: Text(
                              'Previous',
                              style: TextStyle(
                                fontSize: context.sp(13).clamp(11.0, 16.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: provider.isFirstQuestion
                                    ? AppColors.textLight
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: context.wp(3).clamp(10.0, 16.0)),
                      Expanded(
                        child: SizedBox(
                          height: context.hp(5.5).clamp(42.0, 52.0),
                          child: ElevatedButton(
                            onPressed: provider.selectedAnswers
                                    .containsKey(provider.currentQuestionIndex)
                                ? () {
                                    if (provider.isLastQuestion) {
                                      provider.submitQuiz();
                                      context.pushReplacement(
                                          '/quiz/${widget.quizId}/completed');
                                    } else {
                                      provider.nextQuestion();
                                    }
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              disabledBackgroundColor:
                                  AppColors.primary.withValues(alpha: 0.35),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    context.wp(3).clamp(10.0, 14.0)),
                              ),
                            ),
                            child: Text(
                              provider.isLastQuestion ? 'Submit' : 'Next',
                              style: TextStyle(
                                fontSize: context.sp(13).clamp(11.0, 16.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
