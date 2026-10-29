import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/assignment_models.dart';
import '../providers/assignments_provider.dart';

class SubmissionStatusScreen extends StatefulWidget {
  const SubmissionStatusScreen({super.key});

  @override
  State<SubmissionStatusScreen> createState() => _SubmissionStatusScreenState();
}

class _SubmissionStatusScreenState extends State<SubmissionStatusScreen> {
  int _selectedTab = 0; // 0=All, 1=Pending, 2=Graded

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssignmentsProvider>().loadAssignments();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssignmentsProvider>();
    final submissions = provider.filteredSubmissions(_selectedTab);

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
                        const AppBackHeader(title: 'My Submissions'),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                        CustomTabBar(
                          tabs: const ['All', 'Pending', 'Graded'],
                          selectedIndex: _selectedTab,
                          onTabChanged: (index) {
                            setState(() {
                              _selectedTab = index;
                            });
                          },
                        ),
                        SizedBox(height: context.hp(2).clamp(10.0, 16.0)),
                        Expanded(
                          child: submissions.isEmpty
                              ? Center(
                                  child: Text(
                                    'No submissions found.',
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(13).clamp(11.0, 15.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: submissions.length,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (ctx, index) {
                                    final item = submissions[index];
                                    return _SubmissionCard(assignment: item);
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

class _SubmissionCard extends StatelessWidget {
  final Assignment assignment;
  const _SubmissionCard({required this.assignment});

  @override
  Widget build(BuildContext context) {
    final bool isGraded = assignment.status == AssignmentStatus.graded;
    final statusColor = assignment.status.color;

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
        border: Border.all(color: AppColors.border),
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
                      BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
                ),
                alignment: Alignment.center,
                child: Text(
                  assignment.courseIcon,
                  style: TextStyle(fontSize: context.sp(16).clamp(14.0, 20.0)),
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
                  assignment.status.label,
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
          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                assignment.submittedAt != null
                    ? 'Submitted on: ${assignment.submittedAt!.day} Oct ${assignment.submittedAt!.year}'
                    : 'Submitted on: 20 Oct 2026',
                style: TextStyle(
                  fontSize: context.sp(11).clamp(9.0, 13.0),
                  fontFamily: 'Inter',
                  color: AppColors.textLight,
                ),
              ),
              if (isGraded && assignment.obtainedMarks != null) ...[
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${assignment.obtainedMarks}',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 18.0),
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                          color: AppColors.success,
                        ),
                      ),
                      TextSpan(
                        text: '/${assignment.totalMarks}',
                        style: TextStyle(
                          fontSize: context.sp(12).clamp(10.0, 14.0),
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          color: AppColors.textMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
