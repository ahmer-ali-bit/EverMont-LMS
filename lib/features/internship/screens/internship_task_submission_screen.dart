import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/internship_provider.dart';

class InternshipTaskSubmissionScreen extends StatelessWidget {
  final String taskId;
  const InternshipTaskSubmissionScreen({super.key, required this.taskId});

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
                  const AppBackHeader(title: 'Submit Task'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  Text(
                    task?.title ?? 'Task Submission',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: context.sp(18).clamp(16.0, 22.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.4).clamp(3.0, 6.0)),
                  Text(
                    task != null
                        ? 'Due: ${_formatDate(task.dueDate)}'
                        : 'Task #$taskId',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: context.sp(12).clamp(11.0, 14.0),
                      color: AppColors.textLight,
                    ),
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  Text(
                    'Upload Files',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14).clamp(13.0, 17.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  // Upload box
                  GestureDetector(
                    onTap: () => provider.attachFile('submission_file.zip'),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: context.hp(3).clamp(18.0, 28.0),
                        horizontal: context.wp(4).clamp(12.0, 18.0),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 14.0),
                        ),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.cloud_upload_outlined,
                            size: context.wp(10).clamp(36.0, 48.0),
                            color: AppColors.primary,
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          Text(
                            'Tap to upload files',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: context.sp(13).clamp(12.0, 15.0),
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(height: context.hp(0.4).clamp(2.0, 4.0)),
                          Text(
                            'PDF, PNG, JPG, ZIP (Max 10MB)',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(11).clamp(10.0, 13.0),
                              color: AppColors.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),

                  if (provider.attachedFileName != null) ...[
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(3.5).clamp(10.0, 14.0),
                        vertical: context.hp(1).clamp(8.0, 12.0),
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
                            Icons.insert_drive_file_outlined,
                            color: AppColors.primary,
                            size: context.wp(5.5).clamp(18.0, 24.0),
                          ),
                          SizedBox(width: context.wp(2.5).clamp(8.0, 12.0)),
                          Expanded(
                            child: Text(
                              provider.attachedFileName!,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                                fontSize: context.sp(12).clamp(11.0, 14.0),
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close_rounded),
                            color: AppColors.error,
                            onPressed: provider.removeFile,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: context.hp(2).clamp(12.0, 18.0)),
                  ],

                  Text(
                    'Add Note (Optional)',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14).clamp(13.0, 17.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                  TextField(
                    controller: provider.notesController,
                    maxLines: 4,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: context.sp(13).clamp(12.0, 15.0),
                      color: AppColors.textDark,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Write any additional notes...',
                      hintStyle: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(13).clamp(12.0, 15.0),
                        color: AppColors.textLight,
                      ),
                      fillColor: AppColors.surface,
                      filled: true,
                      contentPadding: EdgeInsets.all(
                        context.wp(3.5).clamp(12.0, 16.0),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          context.wp(2.5).clamp(8.0, 12.0),
                        ),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          context.wp(2.5).clamp(8.0, 12.0),
                        ),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          context.wp(2.5).clamp(8.0, 12.0),
                        ),
                        borderSide: const BorderSide(color: AppColors.primary),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(3).clamp(20.0, 32.0)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              await provider.submitTask();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Task submitted successfully!'),
                                    backgroundColor: AppColors.success,
                                  ),
                                );
                                context.pop();
                              }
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
                      child: provider.isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: AppColors.textInverse,
                                strokeWidth: 2.5,
                              ),
                            )
                          : Text(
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