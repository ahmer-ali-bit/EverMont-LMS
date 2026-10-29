import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class CommentsFeedbackScreen extends StatelessWidget {
  final String projectId;
  const CommentsFeedbackScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final comments = provider.selectedProject?.projectComments ?? [];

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
                  const AppBackHeader(title: 'Comments & Feedback'),
                  SizedBox(height: context.hp(2)),

                  Expanded(
                    child: comments.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.forum_outlined, size: context.wp(18).clamp(60.0, 90.0), color: AppColors.textLight),
                                SizedBox(height: context.hp(2)),
                                Text(
                                  'No comments yet',
                                  style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: AppColors.textMedium),
                                ),
                                Text(
                                  'Start the discussion!',
                                  style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(12), color: AppColors.textLight),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: comments.length,
                            itemBuilder: (ctx, index) => _CommentCard(comment: comments[index]),
                          ),
                  ),
                  SizedBox(height: context.hp(1)),

                  // Input Box
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(3).clamp(10.0, 14.0),
                      vertical: context.hp(0.8).clamp(5.0, 8.0),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: provider.commentController,
                            decoration: InputDecoration(
                              hintText: 'Write a comment...',
                              border: InputBorder.none,
                              isDense: true,
                              hintStyle: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textLight),
                            ),
                            style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textDark),
                            textInputAction: TextInputAction.send,
                            onSubmitted: provider.addProjectComment,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => provider.addProjectComment(provider.commentController.text),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                            child: Icon(Icons.send_rounded, color: Colors.white, size: context.sp(18)),
                          ),
                        ),
                      ],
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

class _CommentCard extends StatelessWidget {
  final TaskComment comment;
  const _CommentCard({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(12.0, 16.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: context.wp(4.5).clamp(16.0, 20.0),
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                child: Text(
                  comment.authorName[0],
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    fontSize: context.sp(13),
                  ),
                ),
              ),
              SizedBox(width: context.wp(2.5)),
              Expanded(
                child: Text(
                  comment.authorName,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(13).clamp(12.0, 15.0),
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Text(
                _formatDate(comment.createdAt),
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: context.sp(10).clamp(9.0, 12.0),
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(1)),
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

  String _formatDate(DateTime dt) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final minute = dt.minute.toString().padLeft(2, '0');
    return '${dt.day} ${months[dt.month - 1]}, $hour:$minute $period';
  }
}