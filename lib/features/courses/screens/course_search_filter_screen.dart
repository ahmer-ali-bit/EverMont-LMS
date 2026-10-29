import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:evermont_lms/features/courses/models/course_models.dart';
import 'package:evermont_lms/features/courses/providers/courses_provider.dart';
import 'package:evermont_lms/features/courses/widgets/course_card.dart';
import 'package:evermont_lms/features/shared/widgets/app_back_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CourseSearchFilterScreen extends StatefulWidget {
  const CourseSearchFilterScreen({super.key});

  @override
  State<CourseSearchFilterScreen> createState() =>
      _CourseSearchFilterScreenState();
}

class _CourseSearchFilterScreenState extends State<CourseSearchFilterScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Local filter state (applied on "Apply Filters" tap)
  CourseCategory _localCategory = CourseCategory.all;
  CourseLevel _localLevel = CourseLevel.all;
  CourseDuration _localDuration = CourseDuration.all;

  @override
  void initState() {
    super.initState();
    final provider = context.read<CoursesProvider>();
    _searchController.text = provider.searchQuery;
    _localCategory = provider.filterCategory;
    _localLevel = provider.filterLevel;
    _localDuration = provider.filterDuration;
    // Listen for real-time search
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    context.read<CoursesProvider>().setSearchQuery(_searchController.text);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoursesProvider>();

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
                  const AppBackHeader(title: 'Search Courses'),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Active Search Field ──
                  Container(
                    height: context.hp(5.5).clamp(42.0, 52.0),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                          context.wp(3).clamp(10.0, 14.0)),
                      border: Border.all(color: AppColors.primary),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(3).clamp(10.0, 16.0),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          color: AppColors.primary,
                          size: context.wp(5).clamp(18.0, 24.0),
                        ),
                        SizedBox(width: context.wp(2).clamp(6.0, 12.0)),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            autofocus: true,
                            decoration: InputDecoration(
                              hintText: 'Search courses...',
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: context.hp(1).clamp(6.0, 12.0),
                              ),
                              hintStyle: TextStyle(
                                fontSize: context.sp(13).clamp(11.0, 16.0),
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
                        if (_searchController.text.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                            },
                            child: Icon(
                              Icons.close_rounded,
                              color: AppColors.textLight,
                              size: context.wp(4.5).clamp(16.0, 22.0),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                  // ── Filters Header ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Filters',
                        style: TextStyle(
                          fontSize: context.sp(16).clamp(14.0, 20.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _localCategory = CourseCategory.all;
                            _localLevel = CourseLevel.all;
                            _localDuration = CourseDuration.all;
                          });
                          provider.clearAllFilters();
                          _searchController.clear();
                        },
                        child: Text(
                          'Clear All',
                          style: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 15.0),
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                  // ── Scrollable Filters + Results ──
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category Section
                          _buildFilterSection(
                            context,
                            title: 'Category',
                            children: [
                              _buildPillRow(
                                context,
                                labels: const [
                                  'All',
                                  'Development',
                                  'Marketing',
                                  'Design'
                                ],
                                selectedIndex: CourseCategory.values
                                    .indexOf(_localCategory),
                                onTap: (i) {
                                  setState(() {
                                    _localCategory = CourseCategory.values[i];
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                                      _buildFilterSection(
                            context,
                            title: 'Level',
                            children: [
                              _buildPillRow(
                                context,
                                labels: const [
                                  'All',
                                  'Beginner',
                                  'Intermediate',
                                  'Advanced',
                                ],
                                selectedIndex: _localLevel == CourseLevel.all
                                    ? 0
                                    : _localLevel == CourseLevel.beginner
                                        ? 1
                                        : _localLevel == CourseLevel.intermediate
                                            ? 2
                                            : 3,
                                onTap: (i) {
                                  setState(() {
                                    switch (i) {
                                      case 0:
                                        _localLevel = CourseLevel.all;
                                        break;
                                      case 1:
                                        _localLevel = CourseLevel.beginner;
                                        break;
                                      case 2:
                                        _localLevel = CourseLevel.intermediate;
                                        break;
                                      case 3:
                                        _localLevel = CourseLevel.advanced;
                                        break;
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),

                          // Duration Section
                          _buildFilterSection(
                            context,
                            title: 'Duration',
                            children: [
                              _buildPillRow(
                                context,
                                labels: const [
                                  'All',
                                  '1-4 weeks',
                                  '1-3 months',
                                  '3+ months'
                                ],
                                selectedIndex: CourseDuration.values
                                    .indexOf(_localDuration),
                                onTap: (i) {
                                  setState(() {
                                    _localDuration = CourseDuration.values[i];
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                          // Apply Filters Button
                          SizedBox(
                            width: double.infinity,
                            height: context.hp(6).clamp(46.0, 56.0),
                            child: ElevatedButton(
                              onPressed: () {
                                provider.setFilterCategory(_localCategory);
                                provider.setFilterLevel(_localLevel);
                                provider.setFilterDuration(_localDuration);
                                context.pop();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      context.wp(3).clamp(10.0, 14.0)),
                                ),
                              ),
                              child: Text(
                                'Apply Filters',
                                style: TextStyle(
                                  fontSize: context.sp(14).clamp(12.0, 18.0),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: context.hp(2).clamp(10.0, 18.0)),

                          // ── Real-time Filtered Results ──
                          Text(
                            'Results (${provider.searchFilteredCourses.length})',
                            style: TextStyle(
                              fontSize: context.sp(13).clamp(11.0, 16.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                          ...provider.searchFilteredCourses.map((course) {
                            return CourseCard(
                              course: course,
                              onTap: () {
                                provider.selectCourse(course.id);
                                context.pop();
                                context.push('/courses/${course.id}');
                              },
                            );
                          }),

                          if (provider.searchFilteredCourses.isEmpty)
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: context.hp(3).clamp(16.0, 28.0)),
                              child: Center(
                                child: Text(
                                  'No courses match your filters',
                                  style: TextStyle(
                                    fontSize: context.sp(13).clamp(11.0, 16.0),
                                    fontFamily: 'Inter',
                                    color: AppColors.textLight,
                                  ),
                                ),
                              ),
                            ),

                          SizedBox(height: context.hp(3).clamp(16.0, 28.0)),
                        ],
                      ),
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

  Widget _buildFilterSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: context.sp(13).clamp(11.0, 16.0),
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
        ...children,
      ],
    );
  }

  Widget _buildPillRow(
    BuildContext context, {
    required List<String> labels,
    required int selectedIndex,
    required ValueChanged<int> onTap,
  }) {
    return Wrap(
      spacing: context.wp(2).clamp(6.0, 10.0),
      runSpacing: context.hp(0.8).clamp(4.0, 8.0),
      children: List.generate(labels.length, (i) {
        final isSelected = selectedIndex == i;
        return GestureDetector(
          onTap: () => onTap(i),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.wp(3.5).clamp(10.0, 18.0),
              vertical: context.hp(0.8).clamp(4.0, 8.0),
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surface,
              borderRadius:
                  BorderRadius.circular(context.wp(5).clamp(16.0, 24.0)),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Text(
              labels[i],
              style: TextStyle(
                fontSize: context.sp(11.5).clamp(9.0, 14.0),
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                color: isSelected ? Colors.white : AppColors.textMedium,
              ),
            ),
          ),
        );
      }),
    );
  }
}
