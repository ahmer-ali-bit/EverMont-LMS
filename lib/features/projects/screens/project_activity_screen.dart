import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class ProjectActivityScreen extends StatelessWidget {
  final String projectId;
  const ProjectActivityScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final activities = provider.selectedProject?.activities ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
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
                  const AppBackHeader(title: 'Project Activity'),
                  SizedBox(height: context.hp(2.5)),

                  Expanded(
                    child: activities.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.timeline_rounded, size: context.wp(18).clamp(60.0, 90.0), color: AppColors.textLight),
                                SizedBox(height: context.hp(2)),
                                Text(
                                  'No activity yet',
                                  style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: AppColors.textMedium),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: activities.length,
                            itemBuilder: (ctx, index) {
                              return _ActivityTile(
                                activity: activities[index],
                                isLast: index == activities.length - 1,
                              );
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

class _ActivityTile extends StatelessWidget {
  final ProjectActivity activity;
  final bool isLast;
  const _ActivityTile({required this.activity, required this.isLast});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;

    switch (activity.type) {
      case ActivityType.projectCreated:
        icon = Icons.flag_rounded;
        color = AppColors.primary;
        break;
      case ActivityType.taskCompleted:
        icon = Icons.check_circle_rounded;
        color = AppColors.success;
        break;
      case ActivityType.taskInProgress:
        icon = Icons.play_circle_fill_rounded;
        color = AppColors.warning;
        break;
      case ActivityType.taskPending:
        icon = Icons.radio_button_unchecked_rounded;
        color = AppColors.textLight;
        break;
      case ActivityType.milestone:
        icon = Icons.star_rounded;
        color = AppColors.gold;
        break;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline column
          Column(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: context.sp(18)),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.border,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
            ],
          ),
          SizedBox(width: context.wp(3)),

          // Content
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: context.hp(2.5)),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          activity.title,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(13).clamp(12.0, 15.0),
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                      if (activity.taskStatus != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            activity.taskStatus!,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: context.sp(9).clamp(8.0, 11.0),
                              color: color,
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: context.hp(0.5)),
                  Text(
                    '${_formatDateTime(activity.timestamp)} · ${activity.description}',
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
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dt) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    final minute = dt.minute.toString().padLeft(2, '0');
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}, $hour:$minute $period';
  }
}