import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/assignment_models.dart';
import '../providers/assignments_provider.dart';

class AssignmentDetailScreen extends StatefulWidget {
  final String assignmentId;
  const AssignmentDetailScreen({super.key, required this.assignmentId});

  @override
  State<AssignmentDetailScreen> createState() => _AssignmentDetailScreenState();
}

class _AssignmentDetailScreenState extends State<AssignmentDetailScreen> {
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

    final bool canSubmit = assignment.status == AssignmentStatus.pending ||
        assignment.status == AssignmentStatus.overdue;
    final bool isGraded = assignment.status == AssignmentStatus.graded;
    final bool isSubmitted = assignment.status == AssignmentStatus.submitted;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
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
                        const AppBackHeader(title: 'Assignment Details'),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        // ── Assignment Title Header Card ──
                        Container(
                          width: double.infinity,
                          padding:
                              EdgeInsets.all(context.wp(4.5).clamp(14.0, 20.0)),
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
                                children: [
                                  Container(
                                    width: context.wp(10).clamp(36.0, 44.0),
                                    height: context.wp(10).clamp(36.0, 44.0),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary
                                          .withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(
                                          context.wp(2).clamp(6.0, 10.0)),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      assignment.courseIcon,
                                      style: TextStyle(
                                          fontSize:
                                              context.sp(16).clamp(14.0, 20.0)),
                                    ),
                                  ),
                                  SizedBox(
                                      width: context.wp(3).clamp(8.0, 12.0)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          assignment.title,
                                          style: TextStyle(
                                            fontSize: context
                                                .sp(15)
                                                .clamp(13.0, 18.0),
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Poppins',
                                            color: AppColors.textDark,
                                          ),
                                        ),
                                        SizedBox(
                                            height: context
                                                .hp(0.2)
                                                .clamp(1.0, 3.0)),
                                        Text(
                                          assignment.courseName,
                                          style: TextStyle(
                                            fontSize:
                                                context.sp(11).clamp(9.0, 13.0),
                                            fontFamily: 'Inter',
                                            color: AppColors.textMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Status badge
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal:
                                          context.wp(2.5).clamp(8.0, 12.0),
                                      vertical: context.hp(0.4).clamp(3.0, 6.0),
                                    ),
                                    decoration: BoxDecoration(
                                      color: assignment.status.color
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(
                                          context.wp(2).clamp(6.0, 10.0)),
                                    ),
                                    child: Text(
                                      assignment.status.label,
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(10).clamp(8.0, 12.0),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Inter',
                                        color: assignment.status.color,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: context.hp(2).clamp(10.0, 16.0)),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Due Date',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(10).clamp(8.0, 12.0),
                                          fontFamily: 'Inter',
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                      SizedBox(
                                          height:
                                              context.hp(0.3).clamp(2.0, 4.0)),
                                      Text(
                                        '${assignment.dueDate.day} Oct ${assignment.dueDate.year}',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(13).clamp(11.0, 15.0),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'Total Marks',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(10).clamp(8.0, 12.0),
                                          fontFamily: 'Inter',
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                      SizedBox(
                                          height:
                                              context.hp(0.3).clamp(2.0, 4.0)),
                                      Text(
                                        '${assignment.totalMarks}',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(13).clamp(11.0, 15.0),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                        // ── Status Info Banner (Submitted / Graded) ──
                        if (isSubmitted || isGraded) ...[
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(
                                context.wp(3.5).clamp(12.0, 16.0)),
                            decoration: BoxDecoration(
                              color: isGraded
                                  ? AppColors.success.withValues(alpha: 0.08)
                                  : AppColors.primary.withValues(alpha: 0.06),
                              borderRadius: BorderRadius.circular(
                                  context.wp(3).clamp(10.0, 14.0)),
                              border: Border.all(
                                color: isGraded
                                    ? AppColors.success.withValues(alpha: 0.3)
                                    : AppColors.primary.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isGraded
                                      ? Icons.verified_rounded
                                      : Icons.check_circle_outline_rounded,
                                  color: isGraded
                                      ? AppColors.success
                                      : AppColors.primary,
                                  size: context.wp(5.5).clamp(20.0, 26.0),
                                ),
                                SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isGraded
                                            ? 'Graded'
                                            : 'Already Submitted',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(13).clamp(11.0, 15.0),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                          color: isGraded
                                              ? AppColors.success
                                              : AppColors.primary,
                                        ),
                                      ),
                                      if (assignment.submittedAt != null)
                                        Text(
                                          'Submitted on ${assignment.submittedAt!.day} Oct ${assignment.submittedAt!.year}',
                                          style: TextStyle(
                                            fontSize:
                                                context.sp(11).clamp(9.0, 13.0),
                                            fontFamily: 'Inter',
                                            color: AppColors.textMedium,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                if (isGraded &&
                                    assignment.obtainedMarks != null)
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '${assignment.obtainedMarks}',
                                          style: TextStyle(
                                            fontSize: context
                                                .sp(18)
                                                .clamp(16.0, 22.0),
                                            fontWeight: FontWeight.w700,
                                            fontFamily: 'Poppins',
                                            color: AppColors.success,
                                          ),
                                        ),
                                        TextSpan(
                                          text: '/${assignment.totalMarks}',
                                          style: TextStyle(
                                            fontSize: context
                                                .sp(13)
                                                .clamp(11.0, 15.0),
                                            fontWeight: FontWeight.w500,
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
                          SizedBox(height: context.hp(2).clamp(12.0, 18.0)),
                        ],

                        // ── Description ──
                        Text(
                          'Description',
                          style: TextStyle(
                            fontSize: context.sp(14).clamp(12.0, 17.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        Text(
                          assignment.description,
                          style: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 14.0),
                            fontFamily: 'Inter',
                            height: 1.5,
                            color: AppColors.textMedium,
                          ),
                        ),
                        if (assignment.requirements.isNotEmpty) ...[
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          ...assignment.requirements.map(
                            (req) => Padding(
                              padding: EdgeInsets.only(
                                  bottom: context.hp(0.5).clamp(3.0, 6.0)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '• ',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(12).clamp(10.0, 14.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textMedium,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      req,
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(12).clamp(10.0, 14.0),
                                        fontFamily: 'Inter',
                                        height: 1.4,
                                        color: AppColors.textMedium,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        // ── Attachments ──
                        if (assignment.attachmentName != null) ...[
                          Text(
                            'Attachments',
                            style: TextStyle(
                              fontSize: context.sp(14).clamp(12.0, 17.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                          Container(
                            padding: EdgeInsets.all(
                                context.wp(3.5).clamp(12.0, 16.0)),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                  context.wp(3).clamp(10.0, 14.0)),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(
                                      context.wp(2.5).clamp(8.0, 12.0)),
                                  decoration: BoxDecoration(
                                    color:
                                        AppColors.error.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(
                                        context.wp(2).clamp(6.0, 10.0)),
                                  ),
                                  child: Icon(
                                    Icons.picture_as_pdf_rounded,
                                    color: AppColors.error,
                                    size: context.wp(5).clamp(18.0, 24.0),
                                  ),
                                ),
                                SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        assignment.attachmentName!,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(12).clamp(10.0, 14.0),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Inter',
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                      SizedBox(
                                          height:
                                              context.hp(0.2).clamp(1.0, 3.0)),
                                      Text(
                                        '${assignment.attachmentSizeMb ?? 2.4} MB',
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
                                IconButton(
                                  icon: Icon(
                                    Icons.download_rounded,
                                    color: AppColors.primary,
                                    size: context.wp(5.5).clamp(20.0, 26.0),
                                  ),
                                  onPressed: () {
                                    // TODO(API): Download file from server
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Downloading ${assignment.attachmentName}...'),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── Bottom Action Area ──
            if (canSubmit)
              // SHOW Submit button only for Pending / Overdue
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(5).clamp(16.0, 24.0),
                  vertical: context.hp(1.5).clamp(12.0, 18.0),
                ),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: SizedBox(
                      width: double.infinity,
                      height: context.hp(6).clamp(46.0, 56.0),
                      child: ElevatedButton(
                        onPressed: () {
                          context.push('/assignments/${assignment.id}/submit');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              assignment.status == AssignmentStatus.overdue
                                  ? AppColors.error
                                  : AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                context.wp(3).clamp(10.0, 14.0)),
                          ),
                        ),
                        child: Text(
                          assignment.status == AssignmentStatus.overdue
                              ? 'Submit Late'
                              : 'Submit Assignment',
                          style: TextStyle(
                            fontSize: context.sp(14).clamp(12.0, 17.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            else if (isSubmitted || isGraded)
              // SHOW disabled / info bar for already submitted/graded
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(5).clamp(16.0, 24.0),
                  vertical: context.hp(1.5).clamp(12.0, 18.0),
                ),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: SizedBox(
                      width: double.infinity,
                      height: context.hp(6).clamp(46.0, 56.0),
                      child: ElevatedButton(
                        onPressed: null, // Disabled
                        style: ElevatedButton.styleFrom(
                          disabledBackgroundColor:
                              AppColors.border.withValues(alpha: 0.6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                context.wp(3).clamp(10.0, 14.0)),
                          ),
                        ),
                        child: Text(
                          isGraded
                              ? 'Graded · ${assignment.obtainedMarks ?? 0}/${assignment.totalMarks}'
                              : 'Already Submitted',
                          style: TextStyle(
                            fontSize: context.sp(14).clamp(12.0, 17.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            color: AppColors.textMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
