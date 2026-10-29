import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:evermont_lms/features/shared/widgets/custom_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResourcesNotesScreen extends StatefulWidget {
  final String courseId;
  final String moduleId;
  final String lessonId;

  const ResourcesNotesScreen({
    super.key,
    required this.courseId,
    required this.moduleId,
    required this.lessonId,
  });

  @override
  State<ResourcesNotesScreen> createState() => _ResourcesNotesScreenState();
}

class _ResourcesNotesScreenState extends State<ResourcesNotesScreen> {
  int _selectedTab = 0;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<CoursesProvider>();
      if (provider.courses.isEmpty) {
        await provider.loadCourses();
      }
      provider.selectLesson(widget.courseId, widget.moduleId, widget.lessonId);
    });
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final lesson = provider.currentLesson;

    if (lesson == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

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
                  // ── Header ──
                  const AppBackHeader(title: 'Resources & Notes'),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Segmented Pill Tabs ──
                  CustomTabBar(
                    tabs: const ['Resources', 'My Notes'],
                    selectedIndex: _selectedTab,
                    onTabChanged: (i) => setState(() => _selectedTab = i),
                    isFilled: true,
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Tab Content ──
                  Expanded(
                    child: _selectedTab == 0
                        ? _buildResourcesTab(context, lesson)
                        : _buildNotesTab(context, provider, lesson),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResourcesTab(BuildContext context, Lesson lesson) {
    final resources = lesson.resources;

    if (resources.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.folder_open_rounded,
              size: context.wp(12).clamp(40.0, 56.0),
              color: AppColors.textLight,
            ),
            SizedBox(height: context.hp(1).clamp(6.0, 12.0)),
            Text(
              'No resources available',
              style: TextStyle(
                fontSize: context.sp(13).clamp(11.0, 16.0),
                fontFamily: 'Inter',
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: resources.length,
      itemBuilder: (ctx, index) {
        final resource = resources[index];
        return _buildResourceCard(context, resource);
      },
    );
  }

  Widget _buildResourceCard(BuildContext context, LessonResource resource) {
    IconData iconData;
    Color iconColor;

    switch (resource.type) {
      case 'PDF':
        iconData = Icons.picture_as_pdf_rounded;
        iconColor = Colors.red.shade600;
        break;
      case 'ZIP':
        iconData = Icons.folder_zip_rounded;
        iconColor = Colors.orange.shade700;
        break;
      default:
        iconData = Icons.link_rounded;
        iconColor = Colors.blue.shade600;
    }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
      padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 14.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: context.wp(10).clamp(36.0, 44.0),
            height: context.wp(10).clamp(36.0, 44.0),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius:
                  BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
            ),
            child: Icon(
              iconData,
              color: iconColor,
              size: context.wp(5).clamp(18.0, 24.0),
            ),
          ),
          SizedBox(width: context.wp(3).clamp(10.0, 14.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resource.name,
                  style: TextStyle(
                    fontSize: context.sp(12.5).clamp(10.0, 15.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: AppColors.textDark,
                  ),
                ),
                if (resource.size.isNotEmpty)
                  Text(
                    '${resource.type} • ${resource.size}',
                    style: TextStyle(
                      fontSize: context.sp(10.5).clamp(8.0, 13.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
              ],
            ),
          ),
          // Download button with SnackBar feedback
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.download_done_rounded,
                          color: Colors.white,
                          size: context.wp(4.5).clamp(16.0, 20.0)),
                      SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                      Text(
                        'Downloading ${resource.name}...',
                        style: TextStyle(
                          fontSize: context.sp(12).clamp(10.0, 14.0),
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                  backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Container(
              width: context.wp(9).clamp(34.0, 42.0),
              height: context.wp(9).clamp(34.0, 42.0),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius:
                    BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
              ),
              child: Icon(
                Icons.download_rounded,
                color: AppColors.primary,
                size: context.wp(4.5).clamp(16.0, 20.0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesTab(
      BuildContext context, CoursesProvider provider, Lesson lesson) {
    return Column(
      children: [
        // Existing notes
        if (lesson.notes.isNotEmpty) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Saved Notes (${lesson.notes.length})',
              style: TextStyle(
                fontSize: context.sp(12).clamp(10.0, 15.0),
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: AppColors.textDark,
              ),
            ),
          ),
          SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
          ...lesson.notes.take(3).map((note) {
            return Container(
              margin: EdgeInsets.only(bottom: context.hp(0.8).clamp(4.0, 8.0)),
              padding: EdgeInsets.all(context.wp(3).clamp(10.0, 14.0)),
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.06),
                borderRadius:
                    BorderRadius.circular(context.wp(2).clamp(6.0, 10.0)),
                border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.content,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
                  Text(
                    _formatTimestamp(note.timestamp),
                    style: TextStyle(
                      fontSize: context.sp(9.5).clamp(8.0, 11.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            );
          }),
          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
        ],

        // Note editor
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Write a Note',
            style: TextStyle(
              fontSize: context.sp(12).clamp(10.0, 15.0),
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
        ),
        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius:
                  BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
              border: Border.all(color: AppColors.border),
            ),
            padding: EdgeInsets.all(context.wp(3).clamp(10.0, 16.0)),
            child: TextField(
              controller: _noteController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                hintText: 'Type your notes here...',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontSize: context.sp(12.5).clamp(10.0, 15.0),
                  fontFamily: 'Inter',
                  color: AppColors.textLight,
                ),
              ),
              style: TextStyle(
                fontSize: context.sp(12.5).clamp(10.0, 15.0),
                fontFamily: 'Inter',
                color: AppColors.textDark,
                height: 1.6,
              ),
            ),
          ),
        ),
        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

        // Save Note Button
        SizedBox(
          width: double.infinity,
          height: context.hp(6).clamp(46.0, 56.0),
          child: ElevatedButton(
            onPressed: () async {
              final content = _noteController.text.trim();
              if (content.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Please write something first'),
                    backgroundColor: AppColors.warning,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
                return;
              }

              await provider.saveNote(
                widget.courseId,
                widget.moduleId,
                widget.lessonId,
                content,
              );

              _noteController.clear();

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            color: Colors.white,
                            size: context.wp(4.5).clamp(16.0, 20.0)),
                        SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                        const Text('Note saved successfully!'),
                      ],
                    ),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.save_rounded,
                  color: Colors.white,
                  size: context.wp(4.5).clamp(16.0, 20.0),
                ),
                SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                Text(
                  'Save Note',
                  style: TextStyle(
                    fontSize: context.sp(14).clamp(12.0, 18.0),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
      ],
    );
  }

  String _formatTimestamp(DateTime dt) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final h = dt.hour > 12 ? dt.hour - 12 : dt.hour;
    final amPm = dt.hour >= 12 ? 'PM' : 'AM';
    final m = dt.minute.toString().padLeft(2, '0');
    return '${months[dt.month - 1]} ${dt.day}, $h:$m $amPm';
  }
}
