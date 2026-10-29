import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/courses/widgets/course_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CoursesListScreen extends StatefulWidget {
  const CoursesListScreen({super.key});

  @override
  State<CoursesListScreen> createState() => _CoursesListScreenState();
}

class _CoursesListScreenState extends State<CoursesListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<CoursesProvider>();
      if (provider.courses.isEmpty) {
        provider.loadCourses();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: provider.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : Padding(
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
                        Text(
                          'Courses',
                          style: TextStyle(
                            fontSize: context.sp(22).clamp(18.0, 28.0),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                        // ── Search Bar ──
                        Container(
                          height: context.hp(5.5).clamp(42.0, 52.0),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                                context.wp(3).clamp(10.0, 14.0)),
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: context.wp(3).clamp(10.0, 16.0),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search_rounded,
                                color: AppColors.textLight,
                                size: context.wp(5).clamp(18.0, 24.0),
                              ),
                              SizedBox(width: context.wp(2).clamp(6.0, 12.0)),
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: (val) {
                                    provider.setSearchQuery(val);
                                  },
                                  decoration: InputDecoration(
                                    hintText: 'Search courses...',
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: context.hp(1).clamp(6.0, 12.0),
                                    ),
                                    hintStyle: TextStyle(
                                      fontSize:
                                          context.sp(13).clamp(11.0, 16.0),
                                      fontFamily: 'Inter',
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontSize: context.sp(13).clamp(11.0, 16.0),
                                    fontFamily: 'Inter',
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ),
                              // Filter icon button → Screen 2
                              GestureDetector(
                                onTap: () {
                                  context.push('/courses/search');
                                },
                                child: Container(
                                  width: context.wp(8).clamp(30.0, 38.0),
                                  height: context.wp(8).clamp(30.0, 38.0),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary
                                        .withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(
                                        context.wp(2).clamp(6.0, 10.0)),
                                  ),
                                  child: Icon(
                                    Icons.tune_rounded,
                                    color: AppColors.primary,
                                    size: context.wp(4.5).clamp(16.0, 22.0),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // ── Category Pills ──
                        SizedBox(
                          height: context.hp(4.5).clamp(32.0, 42.0),
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: CourseCategory.values.length,
                            separatorBuilder: (_, __) =>
                                SizedBox(width: context.wp(2).clamp(6.0, 10.0)),
                            itemBuilder: (ctx, index) {
                              final cat = CourseCategory.values[index];
                              final isSelected = provider.filterCategory == cat;
                              return GestureDetector(
                                onTap: () {
                                  provider.setFilterCategory(cat);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: context.wp(4).clamp(12.0, 20.0),
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.surface,
                                    borderRadius: BorderRadius.circular(
                                        context.wp(5).clamp(16.0, 24.0)),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.border,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    cat == CourseCategory.all
                                        ? 'All'
                                        : cat.name[0].toUpperCase() +
                                            cat.name.substring(1),
                                    style: TextStyle(
                                      fontSize:
                                          context.sp(12).clamp(10.0, 15.0),
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Inter',
                                      color: isSelected
                                          ? Colors.white
                                          : AppColors.textMedium,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                        // ── Course List ──
                        Expanded(
                          child: provider.filteredCourses.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.search_off_rounded,
                                        size: context.wp(12).clamp(40.0, 56.0),
                                        color: AppColors.textLight,
                                      ),
                                      SizedBox(
                                          height:
                                              context.hp(1).clamp(6.0, 12.0)),
                                      Text(
                                        'No courses found',
                                        style: TextStyle(
                                          fontSize:
                                              context.sp(14).clamp(12.0, 18.0),
                                          fontFamily: 'Inter',
                                          color: AppColors.textLight,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: provider.filteredCourses.length,
                                  itemBuilder: (ctx, index) {
                                    final course =
                                        provider.filteredCourses[index];
                                    return CourseCard(
                                      course: course,
                                      onTap: () {
                                        provider.selectCourse(course.id);
                                        context.push('/courses/${course.id}');
                                      },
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
