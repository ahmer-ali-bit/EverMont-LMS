import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:evermont_lms/features/shared/widgets/custom_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LessonScreen extends StatefulWidget {
  final String courseId;
  final String moduleId;
  final String lessonId;

  const LessonScreen({
    super.key,
    required this.courseId,
    required this.moduleId,
    required this.lessonId,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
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
    // Reset system UI if user leaves while fullscreen
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();
    final lesson = provider.currentLesson;
    final course = provider.selectedCourse;
    final module = provider.currentModule;

    if (lesson == null || course == null || module == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    // ═══════════════════════════════════════════════════════════
    // FULLSCREEN MODE
    // ═══════════════════════════════════════════════════════════
    if (provider.isFullscreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);

      return Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child:
              _buildVideoPlayer(context, provider, lesson, isFullscreen: true),
        ),
      );
    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }

    // ═══════════════════════════════════════════════════════════
    // NORMAL MODE
    // ═══════════════════════════════════════════════════════════
    final nextLesson = provider.getNextLesson(
        widget.courseId, widget.moduleId, widget.lessonId);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(5).clamp(16.0, 24.0),
                vertical: context.hp(1).clamp(6.0, 12.0),
              ),
              child: AppBackHeader(
                title: lesson.title,
                actions: [
                  Text(
                    'Lesson ${lesson.lessonNumber}',
                    style: TextStyle(
                      fontSize: context.sp(11).clamp(9.0, 13.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),

            // ── Video Player ──
            _buildVideoPlayer(context, provider, lesson),

            // ── Content Area (scrollable) ──
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Column(
                    children: [
                      // ── Scrollable Content ──
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.wp(5).clamp(16.0, 24.0),
                            vertical: context.hp(1.5).clamp(8.0, 14.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Lesson Title
                              Text(
                                lesson.title,
                                style: TextStyle(
                                  fontSize: context.sp(17).clamp(14.0, 22.0),
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Poppins',
                                  color: AppColors.textDark,
                                ),
                              ),
                              SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),

                              // Module name + Duration
                              Row(
                                children: [
                                  Icon(
                                    Icons.folder_open_rounded,
                                    size: context.wp(3.5).clamp(12.0, 16.0),
                                    color: AppColors.textLight,
                                  ),
                                  SizedBox(
                                      width: context.wp(1).clamp(3.0, 6.0)),
                                  Flexible(
                                    child: Text(
                                      lesson.moduleName,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize:
                                            context.sp(11).clamp(9.0, 13.0),
                                        fontFamily: 'Inter',
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                      width: context.wp(3).clamp(8.0, 14.0)),
                                  Icon(
                                    Icons.access_time_rounded,
                                    size: context.wp(3.5).clamp(12.0, 16.0),
                                    color: AppColors.textLight,
                                  ),
                                  SizedBox(
                                      width: context.wp(1).clamp(3.0, 6.0)),
                                  Text(
                                    lesson.durationLabel,
                                    style: TextStyle(
                                      fontSize: context.sp(11).clamp(9.0, 13.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                  height: context.hp(1.5).clamp(8.0, 14.0)),

                              // Tabs
                              CustomTabBar(
                                tabs: const ['Lesson Notes', 'Comments'],
                                selectedIndex: provider.lessonContentTab,
                                onTabChanged: provider.setLessonContentTab,
                              ),
                              SizedBox(
                                  height: context.hp(1.5).clamp(8.0, 14.0)),

                              // Tab Content
                              if (provider.lessonContentTab == 0)
                                _buildNotesTab(context, lesson)
                              else
                                _buildCommentsTab(context),

                              SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                              // ── Next Lesson Card ──
                              if (nextLesson != null)
                                _buildNextLessonCard(
                                    context, nextLesson, course, module),

                              SizedBox(height: context.hp(2).clamp(10.0, 18.0)),
                            ],
                          ),
                        ),
                      ),

                      // ═══════════════════════════════════════════════
                      // FIXED BOTTOM: Mark as Complete Button
                      // (Dono tabs mein hamesha dikhega)
                      // ═══════════════════════════════════════════════
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(5).clamp(16.0, 24.0),
                          vertical: context.hp(1.5).clamp(8.0, 14.0),
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.surface,
                          border: Border(
                            top: BorderSide(
                              color: AppColors.border,
                              width: 0.5,
                            ),
                          ),
                        ),
                        child: SafeArea(
                          top: false,
                          child: !lesson.isCompleted
                              ? SizedBox(
                                  width: double.infinity,
                                  height: context.hp(6).clamp(46.0, 56.0),
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      await provider.markLessonComplete(
                                        widget.courseId,
                                        widget.moduleId,
                                        widget.lessonId,
                                      );
                                      if (context.mounted) {
                                        context.push(
                                          '/courses/${widget.courseId}/modules/${widget.moduleId}/lessons/${widget.lessonId}/completed',
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                            context.wp(3).clamp(10.0, 14.0)),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.check_circle_outline_rounded,
                                          color: Colors.white,
                                          size: context.wp(5).clamp(18.0, 24.0),
                                        ),
                                        SizedBox(
                                            width:
                                                context.wp(2).clamp(6.0, 10.0)),
                                        Text(
                                          'Mark as Complete',
                                          style: TextStyle(
                                            fontSize: context
                                                .sp(14)
                                                .clamp(12.0, 18.0),
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Poppins',
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : Container(
                                  width: double.infinity,
                                  height: context.hp(6).clamp(46.0, 56.0),
                                  decoration: BoxDecoration(
                                    color: AppColors.success
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(
                                        context.wp(3).clamp(10.0, 14.0)),
                                    border: Border.all(
                                      color: AppColors.success
                                          .withValues(alpha: 0.3),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.check_circle_rounded,
                                        color: AppColors.success,
                                        size: context.wp(5).clamp(18.0, 24.0),
                                      ),
                                      SizedBox(
                                          width:
                                              context.wp(2).clamp(6.0, 10.0)),
                                      Text(
                                        'Completed',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(14).clamp(12.0, 18.0),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                          color: AppColors.success,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(
      BuildContext context, CoursesProvider provider, Lesson lesson,
      {bool isFullscreen = false}) {
    final totalDuration = lesson.duration;
    final currentPosition = provider.videoPosition;
    final progress = totalDuration.inSeconds > 0
        ? currentPosition.inSeconds / totalDuration.inSeconds
        : 0.0;

    String formatDuration(Duration d) {
      final mins = d.inMinutes.toString().padLeft(2, '0');
      final secs = (d.inSeconds % 60).toString().padLeft(2, '0');
      return '$mins:$secs';
    }

    final playerHeight = isFullscreen
        ? MediaQuery.of(context).size.height
        : context.hp(26).clamp(190.0, 270.0);

    return Container(
      width: double.infinity,
      height: playerHeight,
      color: AppColors.primary900,
      child: Stack(
        children: [
          // Center play/pause
          Center(
            child: GestureDetector(
              onTap: () => provider.togglePlayPause(),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Container(
                  key: ValueKey(provider.isPlaying),
                  width: context.wp(16).clamp(56.0, 72.0),
                  height: context.wp(16).clamp(56.0, 72.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    provider.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: context.wp(9).clamp(32.0, 44.0),
                  ),
                ),
              ),
            ),
          ),

          // Fullscreen: Back button (top-left)
          if (isFullscreen)
            Positioned(
              top: context.hp(1).clamp(6.0, 12.0),
              left: context.wp(2).clamp(8.0, 14.0),
              child: GestureDetector(
                onTap: () {
                  provider.exitFullscreen();
                },
                child: Container(
                  padding: EdgeInsets.all(context.wp(2).clamp(6.0, 10.0)),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: context.wp(5).clamp(18.0, 24.0),
                  ),
                ),
              ),
            ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(4).clamp(12.0, 20.0),
                vertical: context.hp(1).clamp(6.0, 10.0),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Scrubber bar
                  SliderTheme(
                    data: SliderThemeData(
                      trackHeight: context.hp(0.4).clamp(2.0, 4.0),
                      thumbShape:
                          const RoundSliderThumbShape(enabledThumbRadius: 6),
                      overlayShape:
                          const RoundSliderOverlayShape(overlayRadius: 12),
                      activeTrackColor: AppColors.primary,
                      inactiveTrackColor: Colors.white.withValues(alpha: 0.3),
                      thumbColor: AppColors.primary,
                    ),
                    child: Slider(
                      value: progress.clamp(0.0, 1.0),
                      onChanged: (val) {
                        final newPos = Duration(
                          seconds: (val * totalDuration.inSeconds).toInt(),
                        );
                        provider.setVideoPosition(newPos);
                      },
                    ),
                  ),

                  // Timer + Controls
                  Row(
                    children: [
                      // Play/Pause
                      GestureDetector(
                        onTap: () => provider.togglePlayPause(),
                        child: Icon(
                          provider.isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: context.wp(5).clamp(18.0, 24.0),
                        ),
                      ),
                      SizedBox(width: context.wp(2).clamp(6.0, 10.0)),

                      // Timer
                      Text(
                        '${formatDuration(currentPosition)} / ${formatDuration(totalDuration)}',
                        style: TextStyle(
                          fontSize: context.sp(11).clamp(9.0, 13.0),
                          fontFamily: 'Inter',
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      const Spacer(),

                      // 🔊 MUTE / UNMUTE toggle
                      GestureDetector(
                        onTap: () {
                          provider.toggleMute();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                provider.isMuted ? '🔇 Muted' : '🔊 Unmuted',
                                style: const TextStyle(fontFamily: 'Inter'),
                              ),
                              duration: const Duration(milliseconds: 800),
                              backgroundColor: AppColors.primary,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          );
                        },
                        child: Icon(
                          provider.isMuted
                              ? Icons.volume_off_rounded
                              : Icons.volume_up_rounded,
                          color: provider.isMuted
                              ? AppColors.coral
                              : Colors.white.withValues(alpha: 0.9),
                          size: context.wp(4.5).clamp(16.0, 22.0),
                        ),
                      ),
                      SizedBox(width: context.wp(3).clamp(8.0, 14.0)),

                      // ⛶ FULLSCREEN toggle
                      GestureDetector(
                        onTap: () {
                          provider.toggleFullscreen();
                        },
                        child: Icon(
                          isFullscreen
                              ? Icons.fullscreen_exit_rounded
                              : Icons.fullscreen_rounded,
                          color: Colors.white.withValues(alpha: 0.9),
                          size: context.wp(5).clamp(18.0, 24.0),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesTab(BuildContext context, Lesson lesson) {
    if (lesson.description.isEmpty && lesson.notes.isEmpty) {
      return Padding(
        padding:
            EdgeInsets.symmetric(vertical: context.hp(3).clamp(16.0, 28.0)),
        child: Center(
          child: Text(
            'No notes available for this lesson.',
            style: TextStyle(
              fontSize: context.sp(13).clamp(11.0, 16.0),
              fontFamily: 'Inter',
              color: AppColors.textLight,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lesson Summary
        if (lesson.description.isNotEmpty) ...[
          Text(
            'Lesson Summary',
            style: TextStyle(
              fontSize: context.sp(13).clamp(11.0, 16.0),
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: context.hp(0.5).clamp(2.0, 6.0)),
          Text(
            lesson.description,
            style: TextStyle(
              fontSize: context.sp(12.5).clamp(10.0, 15.0),
              fontFamily: 'Inter',
              color: AppColors.textMedium,
              height: 1.6,
            ),
          ),
          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
        ],

        // Saved Notes
        if (lesson.notes.isNotEmpty) ...[
          Text(
            'Your Notes (${lesson.notes.length})',
            style: TextStyle(
              fontSize: context.sp(13).clamp(11.0, 16.0),
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
          ...lesson.notes.map((note) {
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
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 15.0),
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: context.hp(0.5).clamp(2.0, 4.0)),
                  Text(
                    _formatTimestamp(note.timestamp),
                    style: TextStyle(
                      fontSize: context.sp(10).clamp(8.0, 12.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _buildCommentsTab(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.hp(3).clamp(16.0, 28.0)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.chat_bubble_outline_rounded,
              size: context.wp(10).clamp(36.0, 48.0),
              color: AppColors.textLight,
            ),
            SizedBox(height: context.hp(1).clamp(6.0, 12.0)),
            Text(
              'No comments yet',
              style: TextStyle(
                fontSize: context.sp(13).clamp(11.0, 16.0),
                fontFamily: 'Inter',
                color: AppColors.textLight,
              ),
            ),
            SizedBox(height: context.hp(0.5).clamp(2.0, 4.0)),
            Text(
              'Be the first to share your thoughts!',
              style: TextStyle(
                fontSize: context.sp(11).clamp(9.0, 13.0),
                fontFamily: 'Inter',
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextLessonCard(BuildContext context, Lesson nextLesson,
      Course course, CourseModule module) {
    return GestureDetector(
      onTap: () {
        final provider = context.read<CoursesProvider>();
        provider.selectLesson(course.id, module.id, nextLesson.id);
        context.push(
          '/courses/${course.id}/modules/${module.id}/lessons/${nextLesson.id}',
        );
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: context.wp(9).clamp(32.0, 40.0),
              height: context.wp(9).clamp(32.0, 40.0),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: AppColors.primary,
                size: context.wp(5).clamp(18.0, 24.0),
              ),
            ),
            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Next Lesson',
                    style: TextStyle(
                      fontSize: context.sp(10).clamp(8.0, 12.0),
                      fontFamily: 'Inter',
                      color: AppColors.textLight,
                    ),
                  ),
                  Text(
                    nextLesson.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(12.5).clamp(10.0, 15.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textMedium,
              size: context.wp(5).clamp(18.0, 24.0),
            ),
          ],
        ),
      ),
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
