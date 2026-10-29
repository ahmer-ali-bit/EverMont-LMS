import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../../shared/widgets/progress_indicator_bar.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class MyInternshipScreen extends StatelessWidget {
  const MyInternshipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InternshipProvider>();
    final items = provider.filteredMyInternships;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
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
                  const AppBackHeader(title: 'My Internship'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  // Toggle buttons
                  Row(
                    children: [
                      Expanded(
                        child: _PillButton(
                          label: 'Current',
                          isSelected: provider.myInternshipTabIndex == 0,
                          onTap: () => provider.setMyInternshipTabIndex(0),
                        ),
                      ),
                      SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
                      Expanded(
                        child: _PillButton(
                          label: 'Completed',
                          isSelected: provider.myInternshipTabIndex == 1,
                          onTap: () => provider.setMyInternshipTabIndex(1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  if (items.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.hp(4).clamp(24.0, 40.0),
                      ),
                      child: Center(
                        child: Text(
                          'No internships found',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(14),
                            color: AppColors.textLight,
                          ),
                        ),
                      ),
                    )
                  else
                    ...items.map((item) => _InternshipCardItem(item: item)),

                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PillButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.hp(5).clamp(38.0, 48.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? AppColors.primary : AppColors.surface,
          foregroundColor:
              isSelected ? AppColors.textInverse : AppColors.primary,
          side: isSelected
              ? BorderSide.none
              : const BorderSide(color: AppColors.primary),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              context.wp(2.5).clamp(8.0, 12.0),
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: context.sp(13).clamp(12.0, 15.0),
          ),
        ),
      ),
    );
  }
}

class _InternshipCardItem extends StatelessWidget {
  final CompletedInternship item;

  const _InternshipCardItem({required this.item});

  @override
  Widget build(BuildContext context) {
    final statusColor =
        item.isCompleted ? AppColors.success : AppColors.warning;
    final statusLabel = item.isCompleted ? 'Completed' : 'In Progress';

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1.5).clamp(10.0, 16.0)),
      padding: EdgeInsets.all(context.wp(4).clamp(14.0, 18.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: context.wp(10).clamp(36.0, 44.0),
                height: context.wp(10).clamp(36.0, 44.0),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius:
                      BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                ),
                child: Icon(
                  Icons.menu_book_rounded,
                  color: AppColors.primary,
                  size: context.wp(5.5).clamp(20.0, 24.0),
                ),
              ),
              SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: context.sp(15).clamp(13.0, 18.0),
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      item.batchName,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(12).clamp(10.0, 13.0),
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(2.5).clamp(8.0, 10.0),
                  vertical: context.hp(0.4).clamp(2.0, 5.0),
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(10).clamp(9.0, 12.0),
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Progress',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: context.sp(11).clamp(10.0, 13.0),
                  color: AppColors.textMedium,
                ),
              ),
              Text(
                '${(item.progress * 100).toInt()}%',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(12).clamp(11.0, 14.0),
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.6).clamp(4.0, 8.0)),
          ProgressIndicatorBar(progress: item.progress),
          SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),

          SizedBox(
            width: double.infinity,
            height: context.hp(5).clamp(38.0, 44.0),
            child: OutlinedButton(
              onPressed: () => context.push(AppRoutes.internshipDetails),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.border),
                foregroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    context.wp(2).clamp(6.0, 10.0),
                  ),
                ),
              ),
              child: Text(
                'View Details',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(12).clamp(11.0, 14.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}