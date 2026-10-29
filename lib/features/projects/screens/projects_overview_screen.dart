import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class ProjectsOverviewScreen extends StatefulWidget {
  const ProjectsOverviewScreen({super.key});

  @override
  State<ProjectsOverviewScreen> createState() => _ProjectsOverviewScreenState();
}

class _ProjectsOverviewScreenState extends State<ProjectsOverviewScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProjectsProvider>().loadProjects();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: provider.loadProjects,
          color: AppColors.primary,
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
                   
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      
                       Text(
                      'My Projects',
                      style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700, fontSize: context.sp(22).clamp(20.0, 28.0), color: AppColors.textDark),
                    ),
                      ],
                    ),
      

                   
                    SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => context.push('/projects/search'),
                            child: Container(
                              height: context.hp(6).clamp(46.0, 54.0),
                              padding: EdgeInsets.symmetric(horizontal: context.wp(3.5).clamp(10.0, 16.0)),
                              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                              child: Row(
                                children: [
                                  Icon(Icons.search_rounded, color: AppColors.textLight, size: context.sp(20)),
                                  SizedBox(width: context.wp(2)),
                                  Text(
                                    provider.searchQuery.isNotEmpty ? provider.searchQuery : 'Search projects...',
                                    style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(13).clamp(11.0, 15.0), color: provider.searchQuery.isNotEmpty ? AppColors.textDark : AppColors.textLight),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: context.wp(2.5)),
                        GestureDetector(
                          onTap: () => context.push('/projects/search'),
                          child: Container(
                            height: context.hp(6).clamp(46.0, 54.0), width: context.hp(6).clamp(46.0, 54.0),
                            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                            child: Icon(Icons.tune_rounded, color: AppColors.primary, size: context.sp(22)),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                    CustomTabBar(
                      tabs: const ['All', 'Ongoing', 'Completed', 'Upcoming'],
                      selectedIndex: provider.dashboardTabIndex,
                      onTabChanged: provider.setDashboardTabIndex,
                    ),
                    SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                    Expanded(
                      child: provider.isLoading
                          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                          : provider.filteredProjects.isEmpty
                              ? Center(child: Text('No projects found', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(16), color: AppColors.textMedium)))
                              : ListView.builder(
                                  physics: const AlwaysScrollableScrollPhysics(),
                                  itemCount: provider.filteredProjects.length,
                                  itemBuilder: (ctx, index) => _ProjectCard(project: provider.filteredProjects[index]),
                                ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final Project project;
  const _ProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    Color statusColor = project.status == ProjectStatus.inProgress ? AppColors.warning : project.status == ProjectStatus.completed ? AppColors.success : AppColors.textLight;
    
    return GestureDetector(
      onTap: () {
        context.read<ProjectsProvider>().selectProject(project.id);
        context.push('/projects/${project.id}');
      },
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(8.0, 14.0)),
        padding: EdgeInsets.all(context.wp(4).clamp(14.0, 18.0)),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: context.wp(11).clamp(40.0, 48.0), height: context.wp(11).clamp(40.0, 48.0),
                  decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                  child: Icon(Icons.folder_rounded, color: AppColors.primary, size: context.sp(22)),
                ),
                SizedBox(width: context.wp(3)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(project.title, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14).clamp(13.0, 17.0), color: AppColors.textDark)),
                      Text(project.category, style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11).clamp(10.0, 13.0), color: AppColors.textLight)),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: context.wp(2.5).clamp(8.0, 11.0), vertical: context.hp(0.5).clamp(3.0, 5.0)),
                  decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
                  child: Text(project.status.label, style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: context.sp(10).clamp(9.0, 12.0), color: statusColor)),
                ),
              ],
            ),
            SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_today_rounded, size: context.sp(13), color: AppColors.textLight),
                    SizedBox(width: context.wp(1.5)),
                    Text('Due: ${project.dueDate.day}/${project.dueDate.month}/${project.dueDate.year}', style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11).clamp(10.0, 13.0), color: AppColors.textLight)),
                  ],
                ),
                Text('${(project.progress * 100).toInt()}%', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(12).clamp(11.0, 14.0), color: AppColors.primary)),
              ],
            ),
            SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
            ProgressIndicatorBar(progress: project.progress, activeColor: AppColors.primary),
          ],
        ),
      ),
    );
  }
}