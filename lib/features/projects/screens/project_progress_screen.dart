import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class ProjectProgressScreen extends StatelessWidget {
  final String projectId;
  const ProjectProgressScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final project = provider.selectedProject;

    if (project == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.primary)));
    }

    final percent = (project.progress * 100).toInt();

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
                  const AppBackHeader(title: 'Project Progress'),
                  SizedBox(height: context.hp(3)),

                  Center(
                    child: Column(
                      children: [
                        SizedBox(
                          width: context.wp(38).clamp(130.0, 180.0),
                          height: context.wp(38).clamp(130.0, 180.0),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CircularProgressIndicator(
                                value: project.progress,
                                strokeWidth: 12,
                                backgroundColor: AppColors.border,
                                valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                              ),
                              Center(
                                child: Text(
                                  '$percent%',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w700,
                                    fontSize: context.sp(28).clamp(24.0, 36.0),
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(2)),
                        Text(
                          'Overall Progress',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 16.0),
                            color: AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(4)),

                  Row(
                    children: [
                      Expanded(child: _StatBox(count: project.completedTasks, label: 'Completed', color: AppColors.success)),
                      SizedBox(width: context.wp(2)),
                      Expanded(child: _StatBox(count: project.pendingTasks, label: 'Pending', color: AppColors.warning)),
                      SizedBox(width: context.wp(2)),
                      Expanded(child: _StatBox(count: project.overdueTasks, label: 'Overdue', color: AppColors.error)),
                    ],
                  ),
                  SizedBox(height: context.hp(4)),

                  Text(
                    'Progress by Task',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(16).clamp(14.0, 18.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(2)),

                  ...project.tasks.map((task) {
                    double taskProgress = task.status == TaskStatus.completed
                        ? 1.0
                        : task.status == TaskStatus.inProgress
                            ? 0.6
                            : 0.0;
                    return _TaskProgressRow(task: task, progress: taskProgress);
                  }),
                  SizedBox(height: context.hp(3)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final int count;
  final String label;
  final Color color;
  const _StatBox({required this.count, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.wp(3).clamp(10.0, 16.0)),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(
        children: [
          Text('$count', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, fontSize: context.sp(22).clamp(20.0, 28.0), color: color)),
          SizedBox(height: context.hp(0.3)),
          Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11).clamp(10.0, 13.0), color: AppColors.textLight)),
        ],
      ),
    );
  }
}

class _TaskProgressRow extends StatelessWidget {
  final ProjectTask task;
  final double progress;
  const _TaskProgressRow({required this.task, required this.progress});

  @override
  Widget build(BuildContext context) {
    IconData icon; Color color;
    if (task.status == TaskStatus.completed) { icon = Icons.check_circle_rounded; color = AppColors.success; }
    else if (task.status == TaskStatus.inProgress) { icon = Icons.play_circle_fill_rounded; color = AppColors.warning; }
    else { icon = Icons.radio_button_unchecked_rounded; color = AppColors.textLight; }

    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(2).clamp(10.0, 16.0)),
      child: Row(
        children: [
          Icon(icon, color: color, size: context.sp(22)),
          SizedBox(width: context.wp(3)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(task.title, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500, fontSize: context.sp(13).clamp(12.0, 15.0), color: AppColors.textDark))),
                    Text('${(progress * 100).toInt()}%', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(12).clamp(11.0, 14.0), color: color)),
                  ],
                ),
                SizedBox(height: context.hp(0.8)),
                ProgressIndicatorBar(progress: progress, activeColor: color, height: 6),
              ],
            ),
          ),
        ],
      ),
    );
  }
}