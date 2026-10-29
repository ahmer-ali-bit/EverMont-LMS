import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class InternshipTaskDetailScreen extends StatefulWidget {
  final String taskId;
  const InternshipTaskDetailScreen({super.key, required this.taskId});

  @override
  State<InternshipTaskDetailScreen> createState() =>
      _InternshipTaskDetailScreenState();
}

class _InternshipTaskDetailScreenState
    extends State<InternshipTaskDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InternshipProvider>().selectTaskById(widget.taskId);
    });
  }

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
    final task = provider.selectedTask;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: task == null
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
                        const AppBackHeader(title: 'Task Detail'),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                task.title,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w700,
                                  fontSize: context.sp(18).clamp(16.0, 22.0),
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                            _StatusBadge(status: task.status),
                          ],
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              size: context.wp(4).clamp(14.0, 18.0),
                              color: AppColors.textLight,
                            ),
                            SizedBox(width: context.wp(1.5).clamp(4.0, 8.0)),
                            Text(
                              'Due: ${_formatDate(task.dueDate)}',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: context.sp(12).clamp(11.0, 14.0),
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        Text(
                          'Description',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(
                            context.wp(4).clamp(12.0, 18.0),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0),
                            ),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            task.description.isEmpty
                                ? 'No description provided.'
                                : task.description,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(13).clamp(12.0, 15.0),
                              height: 1.5,
                              color: AppColors.textMedium,
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        if (task.attachments.isNotEmpty) ...[
                          Text(
                            'Attachments',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: context.sp(14).clamp(13.0, 17.0),
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
                          ...task.attachments.map(
                            (file) => Container(
                              margin: EdgeInsets.only(
                                bottom: context.hp(1).clamp(6.0, 10.0),
                              ),
                              padding: EdgeInsets.all(
                                context.wp(3.5).clamp(10.0, 14.0),
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(
                                  context.wp(2.5).clamp(8.0, 12.0),
                                ),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.picture_as_pdf_rounded,
                                    color: AppColors.error,
                                    size: context.wp(6).clamp(20.0, 26.0),
                                  ),
                                  SizedBox(width: context.wp(3)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          file.fileName,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500,
                                            fontSize: context
                                                .sp(12)
                                                .clamp(11.0, 14.0),
                                            color: AppColors.textDark,
                                          ),
                                        ),
                                        Text(
                                          '${file.sizeMb} MB',
                                          style: TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: context
                                                .sp(10)
                                                .clamp(9.0, 12.0),
                                            color: AppColors.textLight,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.download_rounded,
                                    color: AppColors.primary,
                                    size: context.wp(5.5).clamp(18.0, 24.0),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                        ],

                        if (task.status != InternshipTaskStatus.completed)
                          SizedBox(
                            width: double.infinity,
                            height: context.hp(6).clamp(46.0, 56.0),
                            child: ElevatedButton(
                              onPressed: () {
                                context.push(
                                  '/internship/tasks/${task.id}/submit',
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.textInverse,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    context.wp(2.5).clamp(8.0, 12.0),
                                  ),
                                ),
                              ),
                              child: Text(
                                'Submit Task',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: context.sp(14).clamp(13.0, 16.0),
                                ),
                              ),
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

class _StatusBadge extends StatelessWidget {
  final InternshipTaskStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color badgeColor;
    Color badgeBg;
    switch (status) {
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

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(3).clamp(8.0, 12.0),
        vertical: context.hp(0.6).clamp(4.0, 8.0),
      ),
      decoration: BoxDecoration(
        color: badgeBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: context.sp(11).clamp(10.0, 13.0),
          color: badgeColor,
        ),
      ),
    );
  }
}