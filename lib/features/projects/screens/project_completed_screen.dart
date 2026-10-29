import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../providers/projects_provider.dart';

class ProjectCompletedScreen extends StatelessWidget {
  final String projectId;
  const ProjectCompletedScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final project = provider.selectedProject;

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
                children: [
                  // Back Button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        child: Icon(Icons.arrow_back_ios_new_rounded, size: context.sp(20), color: AppColors.textDark),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(4)),

                  // Trophy Image / Icon Fallback
                  _buildTrophy(context),
                  SizedBox(height: context.hp(3)),

                  Text(
                    'Project Completed!',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: context.sp(22).clamp(20.0, 28.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1)),
                  Text(
                    'Great job! You have successfully\ncompleted this project.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: context.sp(13).clamp(12.0, 15.0),
                      color: AppColors.textMedium,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: context.hp(4)),

                  // Project Info Card
                  if (project != null)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(context.wp(5).clamp(16.0, 24.0)),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(context.wp(3).clamp(10.0, 14.0)),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.phone_android_rounded, color: Colors.white, size: context.sp(28)),
                          ),
                          SizedBox(height: context.hp(1.5)),
                          Text(
                            project.title,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: context.sp(16).clamp(15.0, 19.0),
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(0.5)),
                          Text(
                            project.category,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(12).clamp(11.0, 14.0),
                              color: AppColors.textLight,
                            ),
                          ),
                          SizedBox(height: context.hp(2)),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: context.wp(3), vertical: context.hp(0.8)),
                            decoration: BoxDecoration(
                              color: AppColors.success.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Completed On ${_formatDate(project.dueDate)}',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                fontSize: context.sp(11).clamp(10.0, 13.0),
                                color: AppColors.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(48.0, 56.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => context.push('/certificates'),
                      child: Text(
                        'View Certificate',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(14).clamp(13.0, 16.0),
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(48.0, 56.0),
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary, width: 1.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => context.go('/projects'),
                      child: Text(
                        'Back to Projects',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(14).clamp(13.0, 16.0),
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrophy(BuildContext context) {
    return Image.asset(
      'assets/images/project_completed.png',
      height: context.hp(22).clamp(130.0, 200.0),
      errorBuilder: (ctx, e, s) => Container(
        width: context.wp(40).clamp(130.0, 180.0),
        height: context.wp(40).clamp(130.0, 180.0),
        decoration: BoxDecoration(
          color: AppColors.gold.withValues(alpha: 0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.emoji_events_rounded, size: context.wp(22).clamp(70.0, 110.0), color: AppColors.gold),
      ),
    );
  }

  String _formatDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }
}