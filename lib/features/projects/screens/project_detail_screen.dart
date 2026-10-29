import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class ProjectDetailScreen extends StatelessWidget {
  final String projectId;
  const ProjectDetailScreen({super.key, required this.projectId});

  // ── 🚀 NAVIGATION MENU (Opens on "View Project Details" tap) ──
  void _showProjectMenu(BuildContext context, Project project) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: EdgeInsets.all(context.wp(6).clamp(20.0, 32.0)),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Project Modules',
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, fontSize: context.sp(18), color: AppColors.textDark),
              ),
              SizedBox(height: context.hp(1)),
              Text(
                'Select a module to view more details.',
                style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13), color: AppColors.textLight),
              ),
              SizedBox(height: context.hp(3)),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _MenuBtn(icon: Icons.task_alt_rounded, title: 'Tasks', onTap: () { Navigator.pop(ctx); context.push('/projects/${project.id}/tasks'); }),
                  _MenuBtn(icon: Icons.group_rounded, title: 'Team', onTap: () { Navigator.pop(ctx); context.push('/projects/${project.id}/team'); }),
                  _MenuBtn(icon: Icons.folder_rounded, title: 'Files', onTap: () { Navigator.pop(ctx); context.push('/projects/${project.id}/files'); }),
                  _MenuBtn(icon: Icons.forum_rounded, title: 'Comments', onTap: () { Navigator.pop(ctx); context.push('/projects/${project.id}/comments'); }),
                  _MenuBtn(icon: Icons.donut_large_rounded, title: 'Progress', onTap: () { Navigator.pop(ctx); context.push('/projects/${project.id}/progress'); }),
                  _MenuBtn(icon: Icons.timeline_rounded, title: 'Activity', onTap: () { Navigator.pop(ctx); context.push('/projects/${project.id}/activity'); }),
                ],
              ),
              SizedBox(height: context.hp(2)),
            ],
          ),
        );
      },
    );
  }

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
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
              child: const AppBackHeader(title: 'Project Details'),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0)),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── 1. Top Cover Banner (Figma Exact) ──
                        Container(
                          width: double.infinity,
                          height: context.hp(14).clamp(100.0, 140.0),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(16),
                            image: DecorationImage(
                              image: const AssetImage('assets/images/evermont logo.png'),
                              fit: BoxFit.contain,
                              colorFilter: ColorFilter.mode(AppColors.primary.withValues(alpha: 0.1), BlendMode.dstATop),
                            ),
                          ),
                          child: Center(
                            child: Image.asset(
                              'assets/images/evermont logo.png',
                              height: context.hp(6).clamp(40.0, 60.0),
                              errorBuilder: (ctx, err, trace) => const Icon(Icons.terrain_rounded, color: Colors.white, size: 50),
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(2.5)),

                        // ── 2. Title & Progress Ring ──
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    project.title,
                                    style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, fontSize: context.sp(18).clamp(16.0, 22.0), color: AppColors.textDark),
                                  ),
                                  SizedBox(height: context.hp(0.3)),
                                  Text(
                                    project.category,
                                    style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(12).clamp(11.0, 14.0), color: AppColors.textLight),
                                  ),
                                  SizedBox(height: context.hp(1.5)),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.success.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      project.status.label,
                                      style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: context.sp(11), color: AppColors.success),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: context.wp(16).clamp(60.0, 75.0),
                              height: context.wp(16).clamp(60.0, 75.0),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  CircularProgressIndicator(
                                    value: project.progress,
                                    strokeWidth: 6,
                                    backgroundColor: AppColors.border,
                                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                                  ),
                                  Center(
                                    child: Text(
                                      '$percent%',
                                      style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, fontSize: context.sp(14).clamp(12.0, 16.0), color: AppColors.primary),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(3)),

                        // ── 3. Start & Due Dates ──
                        Row(
                          children: [
                            Expanded(child: _DateWidget(icon: Icons.calendar_today_rounded, label: 'Start Date', date: _formatDate(project.startDate))),
                            SizedBox(width: context.wp(4)),
                            Expanded(child: _DateWidget(icon: Icons.flag_rounded, label: 'Due Date', date: _formatDate(project.dueDate))),
                          ],
                        ),
                        SizedBox(height: context.hp(3)),

                        // ── 4. Description ──
                        Text(
                          project.description,
                          style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13).clamp(12.0, 15.0), color: AppColors.textMedium, height: 1.5),
                        ),
                        SizedBox(height: context.hp(3)),

                        // ── 5. Key Technologies ──
                        Text('Key Technologies', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(15).clamp(14.0, 18.0), color: AppColors.textDark)),
                        SizedBox(height: context.hp(1.5)),
                        Wrap(
                          spacing: 8, runSpacing: 8,
                          children: project.technologies.map((t) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.primary.withValues(alpha: 0.2))),
                              child: Text(t, style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500, fontSize: context.sp(11).clamp(10.0, 13.0), color: AppColors.primary)),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: context.hp(3)),

                        // ── 6. Team Members Row ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Team Members', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(15).clamp(14.0, 18.0), color: AppColors.textDark)),
                          ],
                        ),
                        SizedBox(height: context.hp(1.5)),
                        SizedBox(
                          height: context.wp(10).clamp(36.0, 48.0),
                          child: Stack(
                            children: [
                              ...project.teamMembers.take(4).toList().asMap().entries.map((e) {
                                return Positioned(
                                  left: e.key * 28.0,
                                  child: Container(
                                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.background, width: 2)),
                                    child: CircleAvatar(
                                      radius: context.wp(4.5).clamp(16.0, 22.0),
                                      backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                                      child: Text(e.value.initials, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(10), color: AppColors.primary)),
                                    ),
                                  ),
                                );
                              }),
                              if (project.teamMembers.length > 4)
                                Positioned(
                                  left: 4 * 28.0,
                                  child: Container(
                                    width: context.wp(9).clamp(32.0, 44.0), height: context.wp(9).clamp(32.0, 44.0),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary, border: Border.all(color: AppColors.background, width: 2)),
                                    alignment: Alignment.center,
                                    child: Text('+${project.teamMembers.length - 4}', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(10), color: Colors.white)),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(4)),

                        // ── 7. View Project Details Button (Bottom CTA) ──
                        SizedBox(
                          width: double.infinity, height: context.hp(6).clamp(48.0, 56.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            onPressed: () => _showProjectMenu(context, project),
                            child: Text('View Project Details', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14).clamp(13.0, 16.0), color: Colors.white)),
                          ),
                        ),
                        SizedBox(height: context.hp(3)),
                      ],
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

  String _formatDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }
}

// ── WIDGETS USED IN DETAIL SCREEN ──

class _DateWidget extends StatelessWidget {
  final IconData icon; final String label; final String date;
  const _DateWidget({required this.icon, required this.label, required this.date});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.textLight, size: context.sp(18)),
        SizedBox(width: context.wp(2)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11).clamp(10.0, 12.0), color: AppColors.textLight)),
            const SizedBox(height: 2),
            Text(date, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(12).clamp(11.0, 14.0), color: AppColors.textDark)),
          ],
        ),
      ],
    );
  }
}

class _MenuBtn extends StatelessWidget {
  final IconData icon; final String title; final VoidCallback onTap;
  const _MenuBtn({required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: context.sp(26)),
            SizedBox(height: context.hp(1)),
            Text(title, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500, fontSize: context.sp(11).clamp(10.0, 13.0), color: AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}