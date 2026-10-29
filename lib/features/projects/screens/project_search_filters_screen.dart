import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/project_models.dart';
import '../providers/projects_provider.dart';

class ProjectSearchFiltersScreen extends StatefulWidget {
  const ProjectSearchFiltersScreen({super.key});

  @override
  State<ProjectSearchFiltersScreen> createState() => _ProjectSearchFiltersScreenState();
}

class _ProjectSearchFiltersScreenState extends State<ProjectSearchFiltersScreen> {
  final TextEditingController _searchCtrl = TextEditingController();

  ProjectStatus? _localStatus;
  ProjectCategory _localCategory = ProjectCategory.all;
  String _localDueDate = 'All';
  String _localSortBy = 'Newest First';

  @override
  void initState() {
    super.initState();
    final p = context.read<ProjectsProvider>();
    _searchCtrl.text = p.searchQuery;
    _localStatus = p.filterStatus;
    _localCategory = p.filterCategory;
    _localDueDate = p.filterDueDate;
    _localSortBy = p.sortBy;
    _searchCtrl.addListener(() => p.setSearchQuery(_searchCtrl.text));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectsProvider>();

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
                  const AppBackHeader(title: 'Projects'),
                  SizedBox(height: context.hp(2)),

                  // Search Field
                  Container(
                    height: context.hp(6).clamp(46.0, 54.0),
                    padding: EdgeInsets.symmetric(horizontal: context.wp(3.5).clamp(10.0, 16.0)),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, color: AppColors.textLight, size: context.sp(20)),
                        SizedBox(width: context.wp(2)),
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            autofocus: true,
                            decoration: InputDecoration(
                              hintText: 'Search projects...',
                              border: InputBorder.none,
                              isDense: true,
                              hintStyle: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: context.sp(13).clamp(11.0, 15.0),
                                color: AppColors.textLight,
                              ),
                            ),
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(13).clamp(11.0, 15.0),
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        if (_searchCtrl.text.isNotEmpty)
                          GestureDetector(
                            onTap: () => _searchCtrl.clear(),
                            child: Icon(Icons.close_rounded, size: context.sp(18), color: AppColors.textLight),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(2.5)),

                  // Filters Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Filters',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(16).clamp(14.0, 18.0),
                          color: AppColors.textDark,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _localStatus = null;
                            _localCategory = ProjectCategory.all;
                            _localDueDate = 'All';
                            _localSortBy = 'Newest First';
                            _searchCtrl.clear();
                          });
                          provider.clearAllFilters();
                        },
                        child: Text(
                          'Clear All',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            fontSize: context.sp(12).clamp(10.0, 14.0),
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(2)),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Status
                          _buildSectionLabel(context, 'Status'),
                          SizedBox(height: context.hp(1)),
                          _buildPillRow(
                            context,
                            labels: const ['All', 'Ongoing', 'Completed', 'Upcoming'],
                            selectedIndex: _localStatus == null
                                ? 0
                                : _localStatus == ProjectStatus.inProgress
                                    ? 1
                                    : _localStatus == ProjectStatus.completed
                                        ? 2
                                        : 3,
                            onTap: (i) {
                              setState(() {
                                switch (i) {
                                  case 0: _localStatus = null; break;
                                  case 1: _localStatus = ProjectStatus.inProgress; break;
                                  case 2: _localStatus = ProjectStatus.completed; break;
                                  case 3: _localStatus = ProjectStatus.upcoming; break;
                                }
                              });
                            },
                          ),
                          SizedBox(height: context.hp(2.5)),

                          // Category
                          _buildSectionLabel(context, 'Category'),
                          SizedBox(height: context.hp(1)),
                          _buildPillRow(
                            context,
                            labels: ProjectCategory.values.map((e) => e.label).toList(),
                            selectedIndex: ProjectCategory.values.indexOf(_localCategory),
                            onTap: (i) => setState(() => _localCategory = ProjectCategory.values[i]),
                          ),
                          SizedBox(height: context.hp(2.5)),

                          // Due Date
                          _buildSectionLabel(context, 'Due Date'),
                          SizedBox(height: context.hp(1)),
                          _buildPillRow(
                            context,
                            labels: const ['All', 'This Week', 'This Month', 'Custom'],
                            selectedIndex: ['All', 'This Week', 'This Month', 'Custom'].indexOf(_localDueDate),
                            onTap: (i) => setState(() => _localDueDate = ['All', 'This Week', 'This Month', 'Custom'][i]),
                          ),
                          SizedBox(height: context.hp(2.5)),

                          // Sort By
                          _buildSectionLabel(context, 'Sort By'),
                          SizedBox(height: context.hp(1)),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: context.wp(4).clamp(12.0, 16.0)),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _localSortBy,
                                isExpanded: true,
                                icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textMedium),
                                items: ['Newest First', 'Oldest First', 'Progress'].map((s) {
                                  return DropdownMenuItem(
                                    value: s,
                                    child: Text(
                                      s,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: context.sp(13),
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (v) => setState(() => _localSortBy = v ?? 'Newest First'),
                              ),
                            ),
                          ),
                          SizedBox(height: context.hp(3)),
                        ],
                      ),
                    ),
                  ),

                  // Apply Button
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(48.0, 56.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        provider.setFilterStatus(_localStatus);
                        provider.setFilterCategory(_localCategory);
                        provider.setFilterDueDate(_localDueDate);
                        provider.setSortBy(_localSortBy);
                        context.pop();
                      },
                      child: Text(
                        'Apply Filters',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(14).clamp(13.0, 17.0),
                          color: Colors.white,
                        ),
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

  Widget _buildSectionLabel(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        fontSize: context.sp(13).clamp(12.0, 15.0),
        color: AppColors.textDark,
      ),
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
      runSpacing: context.hp(1).clamp(6.0, 10.0),
      children: List.generate(labels.length, (i) {
        final isSelected = selectedIndex == i;
        return GestureDetector(
          onTap: () => onTap(i),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.wp(3.5).clamp(10.0, 16.0),
              vertical: context.hp(1).clamp(6.0, 10.0),
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
            ),
            child: Text(
              labels[i],
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: context.sp(12).clamp(10.0, 14.0),
                color: isSelected ? Colors.white : AppColors.textMedium,
              ),
            ),
          ),
        );
      }),
    );
  }
}