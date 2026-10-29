import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/quiz_models.dart';
import '../providers/quiz_provider.dart';

class QuizListScreen extends StatefulWidget {
  const QuizListScreen({super.key});

  @override
  State<QuizListScreen> createState() => _QuizListScreenState();
}

class _QuizListScreenState extends State<QuizListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizProvider>().loadQuizList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuizProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : Padding(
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
                        AppBackHeader(
                          title: 'Quizzes',
                          actions: [
                            IconButton(
                              icon: Icon(
                                Icons.search_rounded,
                                color: AppColors.textDark,
                                size: context.wp(5.5).clamp(20.0, 26.0),
                              ),
                              onPressed: () {
                                // TODO(API): Implement Quiz Search
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                        CustomTabBar(
                          tabs: const ['All', 'Upcoming', 'Completed'],
                          selectedIndex: provider.quizTabIndex,
                          onTabChanged: provider.setQuizTabIndex,
                        ),
                        SizedBox(height: context.hp(2).clamp(10.0, 16.0)),
                        Expanded(
                          child: provider.filteredQuizList.isEmpty
                              ? Center(
                                  child: Text(
                                    'No quizzes found.',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(13).clamp(11.0, 15.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: provider.filteredQuizList.length,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (ctx, index) {
                                    final quiz =
                                        provider.filteredQuizList[index];
                                    return _QuizItemCard(quiz: quiz);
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

class _QuizItemCard extends StatelessWidget {
  final QuizItem quiz;
  const _QuizItemCard({required this.quiz});

  @override
  Widget build(BuildContext context) {
    final statusColor = quiz.status.color;

    return GestureDetector(
      onTap: () {
        if (quiz.status == QuizStatus.available) {
          context.push('/quiz/${quiz.id}');
        } else if (quiz.status == QuizStatus.completed) {
          context.push('/quiz/${quiz.id}/result');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('This quiz is upcoming and not yet available.'),
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
        padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: context.wp(10).clamp(36.0, 44.0),
                  height: context.wp(10).clamp(36.0, 44.0),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius:
                        BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.quiz_rounded,
                    color: AppColors.primary,
                    size: context.wp(5.5).clamp(20.0, 26.0),
                  ),
                ),
                SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        quiz.title,
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 17.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: context.hp(0.2).clamp(1.0, 3.0)),
                      Text(
                        quiz.courseName,
                        style: TextStyle(
                          fontSize: context.sp(11).clamp(9.0, 13.0),
                          fontFamily: 'Inter',
                          color: AppColors.textMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.wp(2.5).clamp(8.0, 12.0),
                    vertical: context.hp(0.4).clamp(3.0, 6.0),
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius:
                        BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
                  ),
                  child: Text(
                    quiz.status.label,
                    style: TextStyle(
                      fontSize: context.sp(10).clamp(8.0, 12.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),
            Divider(color: AppColors.border.withValues(alpha: 0.6), height: 1),
            SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: context.wp(3.5).clamp(12.0, 16.0),
                      color: AppColors.textLight,
                    ),
                    SizedBox(width: context.wp(1.5).clamp(4.0, 8.0)),
                    Text(
                      'Due: ${quiz.scheduledDate.day} Oct ${quiz.scheduledDate.year}',
                      style: TextStyle(
                        fontSize: context.sp(11).clamp(9.0, 13.0),
                        fontFamily: 'Inter',
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
                if (quiz.score != null) ...[
                  Text(
                    'Score: ${quiz.score}%',
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                      color: AppColors.success,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
