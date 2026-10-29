import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class InternshipProjectsScreen extends StatelessWidget {
  const InternshipProjectsScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final internship = context.watch<InternshipProvider>().internship;
    final projects = internship?.projects ?? [];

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
                  const AppBackHeader(title: 'Internship Projects'),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  // Illustration top
                  Center(
                    child: Image.asset(
                      'assets/images/internship project.png',
                      height: context.hp(20).clamp(120.0, 160.0),
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Container(
                        height: 120,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.workspaces_outlined, // FIXED TYPO HERE
                          size: 60,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  if (projects.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.hp(3).clamp(18.0, 30.0),
                      ),
                      child: Center(
                        child: Text(
                          'No projects assigned yet',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(14),
                            color: AppColors.textLight,
                          ),
                        ),
                      ),
                    )
                  else
                    ...projects.asMap().entries.map((entry) {
                      final idx = entry.key + 1;
                      final proj = entry.value;
                      return _ProjectCard(
                        index: idx,
                        project: proj,
                        deadlineText: _formatDate(proj.deadline),
                      );
                    }),

                  SizedBox(height: context.hp(2).clamp(14.0, 22.0)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () => context.go(AppRoutes.projects),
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
                        'View All Projects',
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

class _ProjectCard extends StatelessWidget {
  final int index;
  final InternshipProject project;
  final String deadlineText;

  const _ProjectCard({
    required this.index,
    required this.project,
    required this.deadlineText,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (project.status) {
      case InternshipProjectStatus.inProgress:
        statusColor = AppColors.warning;
        break;
      case InternshipProjectStatus.completed:
        statusColor = AppColors.success;
        break;
      case InternshipProjectStatus.notStarted:
        statusColor = AppColors.textLight;
        break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 18.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Project $index',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  fontSize: context.sp(11).clamp(10.0, 13.0),
                  color: AppColors.textLight,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(2.5).clamp(8.0, 12.0),
                  vertical: context.hp(0.4).clamp(2.0, 5.0),
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  project.status.label,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(10).clamp(9.0, 12.0),
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.5).clamp(3.0, 6.0)),
          Text(
            project.title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: context.sp(16).clamp(14.0, 18.0),
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
          Text(
            project.technologies,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(12).clamp(11.0, 14.0),
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Deadline: $deadlineText',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: context.sp(11).clamp(10.0, 13.0),
                  color: AppColors.textLight,
                ),
              ),
              Text(
                '${(project.progress * 100).toInt()}%',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(12).clamp(11.0, 14.0),
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
          ProgressIndicatorBar(progress: project.progress),
        ],
      ),
    );
  }
}