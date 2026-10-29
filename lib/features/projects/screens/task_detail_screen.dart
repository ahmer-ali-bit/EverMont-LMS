import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class TaskDetailScreen extends StatelessWidget {
  final String projectId;
  final String taskId;
  const TaskDetailScreen({super.key, required this.projectId, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final task = provider.selectedTask;

    if (task == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.primary)));
    }

    final statusColor = _getStatusColor(task.status);
    final priorityColor = _getPriorityColor(task.priority);

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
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
                  const AppBackHeader(title: 'Task Details'),
                  SizedBox(height: context.hp(2)),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + Status
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.wp(3).clamp(10.0, 14.0),
                                  vertical: context.hp(0.6).clamp(4.0, 7.0),
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  task.status.label,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.sp(11).clamp(10.0, 13.0),
                                    color: statusColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(2)),

                          // Due Date & Priority Row
                          Row(
                            children: [
                              Expanded(
                                child: _InfoBox(
                                  label: 'Due Date',
                                  value: _formatDate(task.dueDate),
                                  valueColor: AppColors.textDark,
                                ),
                              ),
                              SizedBox(width: context.wp(3)),
                              Expanded(
                                child: _InfoBox(
                                  label: 'Priority',
                                  value: task.priority.label,
                                  valueColor: priorityColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(2.5)),

                          // Description
                          _SectionTitle(context, 'Description'),
                          SizedBox(height: context.hp(1)),
                          Text(
                            task.description.isEmpty ? 'No description provided.' : task.description,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(13).clamp(12.0, 15.0),
                              color: AppColors.textMedium,
                              height: 1.5,
                            ),
                          ),
                          SizedBox(height: context.hp(2.5)),

                          // Attachments
                          if (task.attachments.isNotEmpty) ...[
                            _SectionTitle(context, 'Attachments'),
                            SizedBox(height: context.hp(1)),
                            ...task.attachments.map((a) => _AttachmentCard(attachment: a)),
                            SizedBox(height: context.hp(2.5)),
                          ],

                          // Comments
                          _SectionTitle(context, 'Comments'),
                          SizedBox(height: context.hp(1)),
                          if (task.comments.isEmpty)
                            Container(
                              padding: EdgeInsets.all(context.wp(4)),
                              alignment: Alignment.center,
                              child: Text(
                                'No comments yet',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: context.sp(12),
                                  color: AppColors.textLight,
                                ),
                              ),
                            )
                          else
                            ...task.comments.map((c) => _CommentItem(comment: c)),
                          SizedBox(height: context.hp(2)),

                          // Comment Input
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: context.wp(3)),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: TextField(
                                    controller: provider.taskCommentController,
                                    decoration: InputDecoration(
                                      hintText: 'Add a comment...',
                                      border: InputBorder.none,
                                      isDense: true,
                                      hintStyle: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textLight),
                                    ),
                                    style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textDark),
                                  ),
                                ),
                              ),
                              SizedBox(width: context.wp(2)),
                              GestureDetector(
                                onTap: () => provider.addTaskComment(provider.taskCommentController.text),
                                child: Container(
                                  padding: EdgeInsets.all(context.wp(2.8).clamp(10.0, 14.0)),
                                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                  child: Icon(Icons.send_rounded, color: Colors.white, size: context.sp(18)),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(2)),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(48.0, 56.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => context.push('/projects/$projectId/tasks/$taskId/submit'),
                      child: Text(
                        'Submit Task',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(14).clamp(13.0, 16.0),
                          color: Colors.white,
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

  Color _getStatusColor(TaskStatus s) {
    switch (s) {
      case TaskStatus.completed: return AppColors.success;
      case TaskStatus.inProgress: return AppColors.warning;
      case TaskStatus.pending: return AppColors.textLight;
    }
  }

  Color _getPriorityColor(TaskPriority p) {
    switch (p) {
      case TaskPriority.high: return AppColors.error;
      case TaskPriority.medium: return AppColors.warning;
      case TaskPriority.low: return AppColors.success;
    }
  }

  String _formatDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }
}

// Helper widget — use as function (not class) for simplicity
Widget _SectionTitle(BuildContext context, String title) {
  return Text(
    title,
    style: TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
      fontSize: context.sp(15).clamp(14.0, 18.0),
      color: AppColors.textDark,
    ),
  );
}

class _InfoBox extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  const _InfoBox({required this.label, required this.value, required this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.wp(3.5).clamp(10.0, 14.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(11).clamp(10.0, 13.0),
              color: AppColors.textLight,
            ),
          ),
          SizedBox(height: context.hp(0.3)),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: context.sp(13).clamp(12.0, 15.0),
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentCard extends StatelessWidget {
  final TaskAttachment attachment;
  const _AttachmentCard({required this.attachment});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;
    final name = attachment.fileName.toLowerCase();

    if (name.endsWith('.pdf')) {
      icon = Icons.picture_as_pdf_rounded;
      color = AppColors.error;
    } else if (name.endsWith('.png') || name.endsWith('.jpg') || name.endsWith('.jpeg')) {
      icon = Icons.image_rounded;
      color = AppColors.teal;
    } else {
      icon = Icons.insert_drive_file_rounded;
      color = AppColors.primary;
    }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
      padding: EdgeInsets.all(context.wp(3).clamp(10.0, 14.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: context.sp(20)),
          ),
          SizedBox(width: context.wp(3)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment.fileName,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(12).clamp(11.0, 14.0),
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  '${attachment.sizeMb} MB',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: context.sp(10).clamp(9.0, 12.0),
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              // TODO(API): Download attachment
            },
            icon: Icon(Icons.download_rounded, color: AppColors.primary, size: context.sp(20)),
          ),
        ],
      ),
    );
  }
}

class _CommentItem extends StatelessWidget {
  final TaskComment comment;
  const _CommentItem({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
      padding: EdgeInsets.all(context.wp(3.5).clamp(10.0, 14.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: context.wp(3.5).clamp(12.0, 16.0),
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                child: Text(
                  comment.authorName[0],
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(11),
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: context.wp(2)),
              Expanded(
                child: Text(
                  comment.authorName,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(12).clamp(11.0, 14.0),
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Text(
                _formatTime(comment.createdAt),
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: context.sp(10).clamp(9.0, 12.0),
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.8)),
          Text(
            comment.text,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(12).clamp(11.0, 14.0),
              color: AppColors.textMedium,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }
}