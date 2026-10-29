import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/assignment_models.dart';
import '../providers/assignments_provider.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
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
                          title: 'Assignments',
                          actions: [
                            IconButton(
                              icon: Icon(
                                Icons.history_edu_rounded,
                                color: AppColors.primary,
                                size: context.wp(5.5).clamp(20.0, 26.0),
                              ),
                              tooltip: 'My Submissions',
                              onPressed: () =>
                                  context.push('/assignments/submissions'),
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                        CustomTabBar(
                          tabs: const [
                            'All',
                            'Pending',
                            'Submitted',
                            'Overdue'
                          ],
                          selectedIndex: provider.tabIndex,
                          onTabChanged: provider.setTabIndex,
                        ),
                        SizedBox(height: context.hp(2).clamp(10.0, 16.0)),
                        Expanded(
                          child: provider.filteredAssignments.isEmpty
                              ? const _AssignmentsEmptyState()
                              : ListView.builder(
                                  itemCount:
                                      provider.filteredAssignments.length,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (ctx, index) {
                                    final assignment =
                                        provider.filteredAssignments[index];
                                    return _AssignmentCard(
                                        assignment: assignment);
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

class _AssignmentCard extends StatelessWidget {
  final Assignment assignment;
  const _AssignmentCard({required this.assignment});

  @override
  Widget build(BuildContext context) {
    final statusColor = assignment.status.color;

    return GestureDetector(
      onTap: () {
        context.read<AssignmentsProvider>().selectAssignment(assignment.id);
        context.push('/assignments/${assignment.id}');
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
                  width: context.wp(11).clamp(40.0, 48.0),
                  height: context.wp(11).clamp(40.0, 48.0),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius:
                        BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    assignment.courseIcon,
                    style: TextStyle(
                      fontSize: context.sp(18).clamp(16.0, 22.0),
                    ),
                  ),
                ),
                SizedBox(width: context.wp(3).clamp(10.0, 14.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        assignment.title,
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 17.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: context.hp(0.2).clamp(2.0, 4.0)),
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
                SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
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
                      fontSize: context.sp(10).clamp(9.0, 12.0),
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
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: context.wp(3.5).clamp(12.0, 16.0),
                  color: AppColors.textLight,
                ),
                SizedBox(width: context.wp(1.5).clamp(4.0, 8.0)),
                Text(
                  'Due: ${assignment.dueDate.day} Oct ${assignment.dueDate.year}',
                  style: TextStyle(
                    fontSize: context.sp(11).clamp(9.0, 13.0),
                    fontFamily: 'Inter',
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AssignmentsEmptyState extends StatelessWidget {
  const _AssignmentsEmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/no_assignments.png',
            height: context.hp(20).clamp(120.0, 170.0),
            errorBuilder: (_, __, ___) => Icon(
              Icons.assignment_turned_in_outlined,
              size: context.wp(20).clamp(60.0, 90.0),
              color: AppColors.textLight.withValues(alpha: 0.5),
            ),
          ),
          SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
          Text(
            'No Assignments Yet',
            style: TextStyle(
              fontSize: context.sp(18).clamp(16.0, 22.0),
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.wp(6).clamp(16.0, 32.0),
            ),
            child: Text(
              'You don\'t have any assignments at the moment. Check back later!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: context.sp(12).clamp(10.0, 14.0),
                fontFamily: 'Inter',
                color: AppColors.textLight,
              ),
            ),
          ),
          SizedBox(height: context.hp(3).clamp(16.0, 24.0)),
          ElevatedButton(
            onPressed: () => context.go('/courses'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(6).clamp(20.0, 32.0),
                vertical: context.hp(1.5).clamp(10.0, 14.0),
              ),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
              ),
            ),
            child: Text(
              'Explore Courses',
              style: TextStyle(
                fontSize: context.sp(13).clamp(11.0, 15.0),
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
