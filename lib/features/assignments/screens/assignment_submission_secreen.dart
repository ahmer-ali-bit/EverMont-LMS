import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/assignments_provider.dart';

class AssignmentSubmissionScreen extends StatefulWidget {
  final String assignmentId;
  const AssignmentSubmissionScreen({super.key, required this.assignmentId});

  @override
  State<AssignmentSubmissionScreen> createState() =>
      _AssignmentSubmissionScreenState();
}

class _AssignmentSubmissionScreenState
    extends State<AssignmentSubmissionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<AssignmentsProvider>();
      if (provider.assignments.isEmpty) {
        await provider.loadAssignments();
      }
      provider.selectAssignment(widget.assignmentId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssignmentsProvider>();
    final assignment = provider.selectedAssignment;

    if (assignment == null || provider.isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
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
                  const AppBackHeader(title: 'Submit Assignment'),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // Assignment Chip Header
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(4).clamp(12.0, 18.0)),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 14.0)),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: context.wp(10).clamp(36.0, 44.0),
                          height: context.wp(10).clamp(36.0, 44.0),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(
                                context.wp(2).clamp(6.0, 10.0)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            assignment.courseIcon,
                            style: TextStyle(
                                fontSize: context.sp(16).clamp(14.0, 20.0)),
                          ),
                        ),
                        SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                assignment.title,
                                style: TextStyle(
                                  fontSize: context.sp(13).clamp(11.0, 16.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                  color: AppColors.textDark,
                                ),
                              ),
                              SizedBox(height: context.hp(0.2).clamp(1.0, 3.0)),
                              Text(
                                assignment.courseName,
                                style: TextStyle(
                                  fontSize: context.sp(11).clamp(9.0, 13.0),
                                  fontFamily: 'Inter',
                                  color: AppColors.textMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // Submission Type Selection
                  Text(
                    'Submission Type',
                    style: TextStyle(
                      fontSize: context.sp(13).clamp(11.0, 16.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                  Row(
                    children: [
                      Expanded(
                        child: _SubmissionTypeTab(
                          icon: Icons.upload_file_rounded,
                          label: 'File Upload',
                          isSelected: provider.submissionType == 0,
                          onTap: () => provider.setSubmissionType(0),
                        ),
                      ),
                      SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                      Expanded(
                        child: _SubmissionTypeTab(
                          icon: Icons.edit_note_rounded,
                          label: 'Text Submission',
                          isSelected: provider.submissionType == 1,
                          onTap: () => provider.setSubmissionType(1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // File Upload Container
                  if (provider.submissionType == 0) ...[
                    Text(
                      'Upload Files',
                      style: TextStyle(
                        fontSize: context.sp(13).clamp(11.0, 16.0),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                    GestureDetector(
                      onTap: () async {
                        try {
                          final List<PlatformFile> result = await FilePicker.pickFiles();
                          if (result != null && result.isNotEmpty) {
                            provider.attachFile(result.first.name);
                          }
                        } catch (e) {
                          debugPrint("File picker error: $e");
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding:
                            EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.02),
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            style: BorderStyle.solid,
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
                              'Tap to upload or browse',
                              style: TextStyle(
                                fontSize: context.sp(12).clamp(10.0, 15.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Inter',
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                            Text(
                              'PDF, DOC, DOCX, ZIP (Max 10MB)',
                              style: TextStyle(
                                fontSize: context.sp(10).clamp(8.0, 12.0),
                                fontFamily: 'Inter',
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (provider.attachedFileName != null) ...[
                      SizedBox(height: context.hp(1.5).clamp(8.0, 12.0)),
                      Container(
                        padding:
                            EdgeInsets.all(context.wp(3).clamp(10.0, 14.0)),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(
                              context.wp(2.5).clamp(8.0, 12.0)),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.insert_drive_file_rounded,
                              color: AppColors.error,
                              size: context.wp(5).clamp(18.0, 24.0),
                            ),
                            SizedBox(width: context.wp(2.5).clamp(6.0, 10.0)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    provider.attachedFileName!,
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(12).clamp(10.0, 14.0),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Inter',
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  Text(
                                    '2.8 MB',
                                    style: TextStyle(
                                      fontSize: context.sp(10).clamp(8.0, 12.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.close_rounded,
                                color: AppColors.textLight,
                                size: context.wp(4.5).clamp(16.0, 20.0),
                              ),
                              onPressed: provider.removeFile,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ] else ...[
                    // Text Submission Input
                    Text(
                      'Submission Text',
                      style: TextStyle(
                        fontSize: context.sp(13).clamp(11.0, 16.0),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                    Container(
                      height: context.hp(16).clamp(110.0, 160.0),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                            context.wp(3).clamp(10.0, 14.0)),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: TextField(
                        controller: provider.textSubmissionController,
                        maxLines: null,
                        style: TextStyle(
                          fontSize: context.sp(12).clamp(10.0, 14.0),
                          fontFamily: 'Inter',
                          color: AppColors.textDark,
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding:
                              EdgeInsets.all(context.wp(3.5).clamp(10.0, 14.0)),
                          hintText:
                              'Type or paste your submission content here...',
                          hintStyle: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 14.0),
                            fontFamily: 'Inter',
                            color: AppColors.textLight,
                          ),
                        ),
                      ),
                    ),
                  ],
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // Additional Notes (Optional)
                  Text(
                    'Add Notes (Optional)',
                    style: TextStyle(
                      fontSize: context.sp(13).clamp(11.0, 16.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                  Container(
                    height: context.hp(12).clamp(80.0, 120.0),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 14.0)),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: TextField(
                      controller: provider.notesController,
                      maxLines: null,
                      style: TextStyle(
                        fontSize: context.sp(12).clamp(10.0, 14.0),
                        fontFamily: 'Inter',
                        color: AppColors.textDark,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.all(context.wp(3.5).clamp(10.0, 14.0)),
                        hintText: 'Write any additional notes...',
                        hintStyle: TextStyle(
                          fontSize: context.sp(12).clamp(10.0, 14.0),
                          fontFamily: 'Inter',
                          color: AppColors.textLight,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(3.5).clamp(20.0, 32.0)),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              await provider.submitAssignment();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'Assignment submitted successfully!'),
                                    backgroundColor: AppColors.success,
                                  ),
                                );
                                context.pop();
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: provider.isLoading
                          ? SizedBox(
                              height: context.hp(2.5).clamp(16.0, 22.0),
                              width: context.hp(2.5).clamp(16.0, 22.0),
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Submit',
                              style: TextStyle(
                                fontSize: context.sp(14).clamp(12.0, 17.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
                                color: Colors.white,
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

class _SubmissionTypeTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SubmissionTypeTab({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: context.hp(1.2).clamp(8.0, 14.0),
          horizontal: context.wp(3).clamp(8.0, 12.0),
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.08)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: context.wp(4.5).clamp(16.0, 20.0),
              color: isSelected ? AppColors.primary : AppColors.textMedium,
            ),
            SizedBox(width: context.wp(2).clamp(4.0, 8.0)),
            Text(
              label,
              style: TextStyle(
                fontSize: context.sp(11).clamp(9.0, 13.0),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontFamily: 'Inter',
                color: isSelected ? AppColors.primary : AppColors.textMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
