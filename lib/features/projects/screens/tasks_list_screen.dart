import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/custom_tab_bar.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class TasksListScreen extends StatelessWidget {
  final String projectId;
  const TasksListScreen({super.key, required this.projectId});

  void _showAddTaskBottomSheet(BuildContext context, ProjectsProvider provider) {
    final titleCtrl = TextEditingController();
    TaskPriority selectedPriority = TaskPriority.medium;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(builder: (context, setState) {
          return Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              top: 24, left: 24, right: 24,
            ),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Create New Task', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(18))),
                SizedBox(height: context.hp(2)),
                TextField(
                  controller: titleCtrl,
                  decoration: InputDecoration(hintText: 'Task Title (e.g. API Setup)', filled: true, fillColor: AppColors.background, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
                ),
                SizedBox(height: context.hp(2)),
                Text('Priority', style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: context.sp(14))),
                SizedBox(height: context.hp(1)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: TaskPriority.values.map((p) {
                    final isSelected = selectedPriority == p;
                    return ChoiceChip(
                      label: Text(p.label, style: TextStyle(color: isSelected ? Colors.white : AppColors.textMedium)),
                      selected: isSelected,
                      selectedColor: p == TaskPriority.high ? AppColors.error : (p == TaskPriority.medium ? AppColors.warning : AppColors.success),
                      onSelected: (v) => setState(() => selectedPriority = p),
                    );
                  }).toList(),
                ),
                SizedBox(height: context.hp(3)),
                SizedBox(
                  width: double.infinity, height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      provider.addNewTask(titleCtrl.text, selectedPriority);
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Task added successfully!'), backgroundColor: AppColors.success));
                    },
                    child: const Text('Add Task', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();
    final tasks = provider.filteredTasks;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(5).clamp(16.0, 24.0), vertical: context.hp(1).clamp(8.0, 16.0)),
          child: Column(
            children: [
              const AppBackHeader(title: 'Tasks'),
              SizedBox(height: context.hp(2)),
              CustomTabBar(tabs: const ['All', 'Pending', 'In Progress', 'Completed'], selectedIndex: provider.taskTabIndex, onTabChanged: provider.setTaskTabIndex),
              SizedBox(height: context.hp(2)),
              Expanded(
                child: tasks.isEmpty
                    ? const Center(child: Text('No tasks in this category', style: TextStyle(color: AppColors.textMedium)))
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (ctx, index) => _TaskCard(task: tasks[index], projectId: projectId),
                      ),
              ),
              SizedBox(height: context.hp(1.5)),
              SizedBox(
                width: double.infinity, height: context.hp(6).clamp(48.0, 56.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () => _showAddTaskBottomSheet(context, provider),
                  icon: const Icon(Icons.add_rounded, color: Colors.white),
                  label: Text('Add Task', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final ProjectTask task;
  final String projectId;
  const _TaskCard({required this.task, required this.projectId});

  @override
  Widget build(BuildContext context) {
    Color statusColor = task.status == TaskStatus.completed ? AppColors.success : (task.status == TaskStatus.inProgress ? AppColors.warning : AppColors.textLight);
    return GestureDetector(
      onTap: () {
        context.read<ProjectsProvider>().selectTask(task.id);
        context.push('/projects/$projectId/tasks/${task.id}');
      },
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(1.5)),
        padding: EdgeInsets.all(context.wp(4)),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
        child: Row(
          children: [
            Icon(Icons.assignment_rounded, color: statusColor, size: context.sp(22)),
            SizedBox(width: context.wp(3)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, fontSize: context.sp(14), color: AppColors.textDark)),
                  Text('Due: ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}', style: TextStyle(fontFamily: 'Inter', fontSize: context.sp(11), color: AppColors.textLight)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(6)),
              child: Text(task.status.label, style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: context.sp(10), color: statusColor)),
            ),
          ],
        ),
      ),
    );
  }
}