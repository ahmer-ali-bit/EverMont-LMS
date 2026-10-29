import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/section_header.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class InternshipScreen extends StatefulWidget {
  const InternshipScreen({super.key});

  @override
  State<InternshipScreen> createState() => _InternshipScreenState();
}

class _InternshipScreenState extends State<InternshipScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InternshipProvider>().loadInternship();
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

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : provider.internship == null
                ? Center(
                    child: Text(
                      'No internship data',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: context.sp(16),
                        color: AppColors.textMedium,
                      ),
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: provider.loadInternship,
                    color: AppColors.primary,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(5).clamp(16.0, 24.0),
                        vertical: context.hp(1).clamp(8.0, 16.0),
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 460),
                          child: _buildContent(context, provider),
                        ),
                      ),
                    ),
                  ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, InternshipProvider provider) {
    final data = provider.internship!;
    final upcoming = data.tasks
        .where((t) => t.status != InternshipTaskStatus.completed)
        .take(3)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
   
      

        // Greeting
        Text(
          'Hello, Areej Khan 👋',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            fontSize: context.sp(20).clamp(18.0, 26.0),
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(0.5).clamp(4.0, 8.0)),
        Text(
          'Your internship journey is in progress.',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: context.sp(13).clamp(11.0, 16.0),
            color: AppColors.textMedium,
          ),
        ),
        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

        // Current Internship Card
        GestureDetector(
          onTap: () => context.push(AppRoutes.internshipDetails),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius:
                  BorderRadius.circular(context.wp(3.5).clamp(12.0, 18.0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Internship',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: context.sp(11).clamp(10.0, 14.0),
                    color: AppColors.textInverse.withValues(alpha: 0.75),
                  ),
                ),
                SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.title,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: context.sp(16).clamp(14.0, 20.0),
                              color: AppColors.textInverse,
                            ),
                          ),
                          SizedBox(height: context.hp(0.4).clamp(2.0, 6.0)),
                          Text(
                            '${data.batchNumber} • ${data.duration}',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              color:
                                  AppColors.textInverse.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Circular progress ring
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 48,
                            height: 48,
                            child: CircularProgressIndicator(
                              value: data.progress,
                              strokeWidth: 4,
                              backgroundColor:
                                  AppColors.textInverse.withValues(alpha: 0.3),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.textInverse,
                              ),
                            ),
                          ),
                          Text(
                            '${(data.progress * 100).toInt()}%',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: context.sp(11).clamp(10.0, 13.0),
                              color: AppColors.textInverse,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: data.progress,
                    minHeight: 6,
                    backgroundColor:
                        AppColors.textInverse.withValues(alpha: 0.25),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.textInverse,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

        // Stats Row
        Row(
          children: [
            Expanded(
              child: _StatItem(
                label: 'Tasks',
                value: '${data.totalTasks}',
                sub: 'Pending ${data.pendingTasks}',
                onTap: () => context.push(AppRoutes.internshipTasks),
              ),
            ),
            SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
            Expanded(
              child: _StatItem(
                label: 'Projects',
                value: '${data.totalProjects}',
                sub: 'Ongoing ${data.ongoingProjects}',
                onTap: () => context.push(AppRoutes.internshipProjects),
              ),
            ),
            SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
            Expanded(
              child: _StatItem(
                label: 'Mentor',
                value: '1',
                sub: 'Assigned',
                onTap: () => context.push(AppRoutes.internshipMentor),
              ),
            ),
            SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
            Expanded(
              child: _StatItem(
                label: 'Certificate',
                value: data.certificateId != null ? '✓' : '—',
                sub: data.certificateId != null ? 'Earned' : 'Not Yet',
                onTap: () {
                  if (data.certificateId != null) {
                    context.push(AppRoutes.internshipCertificate);
                  } else {
                    context.push(AppRoutes.internshipCompletion);
                  }
                },
              ),
            ),
          ],
        ),
        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

        // Quick Actions
        Text(
          'Quick Actions',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: context.sp(14).clamp(12.0, 18.0),
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _QuickAction(
              icon: Icons.task_alt_rounded,
              label: 'Tasks',
              onTap: () => context.push(AppRoutes.internshipTasks),
            ),
            _QuickAction(
              icon: Icons.folder_rounded,
              label: 'Projects',
              onTap: () => context.push(AppRoutes.internshipProjects),
            ),
            _QuickAction(
              icon: Icons.bar_chart_rounded,
              label: 'Performance',
              onTap: () => context.push(AppRoutes.internshipPerformance),
            ),
            _QuickAction(
              icon: Icons.person_rounded,
              label: 'Mentor',
              onTap: () => context.push(AppRoutes.internshipMentor),
            ),
            _QuickAction(
              icon: Icons.calendar_month_rounded,
              label: 'Calendar',
              onTap: () => context.push(AppRoutes.internshipCalendar),
            ),
          ],
        ),
        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

        // Upcoming Tasks
        SectionHeader(
          title: 'Upcoming Tasks',
          actionText: 'View All',
          onAction: () => context.push(AppRoutes.internshipTasks),
        ),
        SizedBox(height: context.hp(1).clamp(6.0, 12.0)),
        if (upcoming.isEmpty)
          const _EmptyBox(message: 'No upcoming tasks')
        else
          ...upcoming.map(
            (task) => _TaskTile(
              task: task,
              dateText: _formatDate(task.dueDate),
              onTap: () {
                provider.selectTask(task);
                context.push('/internship/tasks/${task.id}');
              },
            ),
          ),

        SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

        // Extra links
        Row(
          children: [
            Expanded(
              child: _LinkChip(
                label: 'My Internship',
                icon: Icons.work_outline_rounded,
                onTap: () => context.push(AppRoutes.internshipMy),
              ),
            ),
            SizedBox(width: context.wp(2.5).clamp(8.0, 12.0)),
            Expanded(
              child: _LinkChip(
                label: 'Completion',
                icon: Icons.emoji_events_outlined,
                onTap: () => context.push(AppRoutes.internshipCompletion),
              ),
            ),
          ],
        ),
        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final VoidCallback onTap;

  const _StatItem({
    required this.label,
    required this.value,
    required this.sub,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: context.hp(1.2).clamp(8.0, 12.0),
          horizontal: context.wp(1.5).clamp(4.0, 8.0),
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: context.sp(16).clamp(14.0, 20.0),
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: context.sp(10).clamp(9.0, 12.0),
                color: AppColors.textDark,
              ),
            ),
            Text(
              sub,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: context.sp(9).clamp(8.0, 11.0),
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: context.wp(12).clamp(44.0, 52.0),
            height: context.wp(12).clamp(44.0, 52.0),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius:
                  BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: context.wp(5.5).clamp(20.0, 26.0),
            ),
          ),
          SizedBox(height: context.hp(0.6).clamp(4.0, 8.0)),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(10).clamp(9.0, 12.0),
              fontWeight: FontWeight.w500,
              color: AppColors.textMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  final InternshipTask task;
  final String dateText;
  final VoidCallback onTap;

  const _TaskTile({
    required this.task,
    required this.dateText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
        padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 14.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(13).clamp(12.0, 16.0),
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
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textLight,
              size: context.wp(6).clamp(20.0, 26.0),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _LinkChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: context.hp(1.4).clamp(10.0, 14.0),
          horizontal: context.wp(3).clamp(10.0, 14.0),
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: context.wp(4.5).clamp(16.0, 20.0), color: AppColors.primary),
            SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: context.sp(12).clamp(11.0, 14.0),
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyBox extends StatelessWidget {
  final String message;
  const _EmptyBox({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.hp(2).clamp(12.0, 20.0)),
      child: Center(
        child: Column(
          children: [
            const Icon(Icons.inbox_outlined, size: 40, color: AppColors.textLight),
            SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
            Text(
              message,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: context.sp(13),
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}