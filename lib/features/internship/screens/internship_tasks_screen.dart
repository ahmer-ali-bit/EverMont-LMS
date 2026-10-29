import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class InternshipTasksScreen extends StatelessWidget {
  const InternshipTasksScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InternshipProvider>();
    final tasks = provider.filteredTasks;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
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
                  const AppBackHeader(title: 'Internship Tasks'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  CustomTabBar(
                    tabs: const ['All', 'Pending', 'Completed'],
                    selectedIndex: provider.taskTabIndex,
                    onTabChanged: provider.setTaskTabIndex,
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  if (tasks.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.hp(4).clamp(24.0, 40.0),
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            const Icon(
                              Icons.assignment_outlined,
                              size: 48,
                              color: AppColors.textLight,
                            ),
                            SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                            Text(
                              'No tasks found',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: context.sp(14),
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...tasks.map(
                      (task) => _TaskCard(
                        task: task,
                        dateText: _formatDate(task.dueDate),
                        onTap: () {
                          provider.selectTask(task);
                          context.push('/internship/tasks/${task.id}');
                        },
                      ),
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

class _TaskCard extends StatelessWidget {
  final InternshipTask task;
  final String dateText;
  final VoidCallback onTap;

  const _TaskCard({
    required this.task,
    required this.dateText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color badgeColor;
    Color badgeBg;
    switch (task.status) {
      case InternshipTaskStatus.completed:
        badgeColor = AppColors.success;
        badgeBg = AppColors.success.withValues(alpha: 0.12);
        break;
      case InternshipTaskStatus.inProgress:
        badgeColor = AppColors.warning;
        badgeBg = AppColors.warning.withValues(alpha: 0.12);
        break;
      case InternshipTaskStatus.pending:
        badgeColor = AppColors.error;
        badgeBg = AppColors.error.withValues(alpha: 0.12);
        break;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1.2).clamp(8.0, 14.0)),
        padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius:
              BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: context.wp(10).clamp(36.0, 44.0),
              height: context.wp(10).clamp(36.0, 44.0),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius:
                    BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
              ),
              child: Icon(
                Icons.assignment_outlined,
                color: AppColors.primary,
                size: context.wp(5.5).clamp(20.0, 24.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14).clamp(12.0, 16.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                  Text(
                    'Due: $dateText',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: context.sp(11).clamp(10.0, 13.0),
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(2.5).clamp(8.0, 12.0),
                vertical: context.hp(0.5).clamp(3.0, 6.0),
              ),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                task.status.label,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(10).clamp(9.0, 12.0),
                  color: badgeColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}