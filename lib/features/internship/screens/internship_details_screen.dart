import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/internship_provider.dart';

class InternshipDetailsScreen extends StatelessWidget {
  const InternshipDetailsScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final internship = context.watch<InternshipProvider>().internship;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: internship == null
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : SingleChildScrollView(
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
                        const AppBackHeader(title: 'Internship Details'),
                        SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                        // Banner
                        Container(
                          width: double.infinity,
                          height: context.hp(16).clamp(110.0, 140.0),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.primary, AppColors.primary600],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(
                              context.wp(3.5).clamp(12.0, 16.0),
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.phone_android_rounded,
                              color: AppColors.textInverse.withValues(alpha: 0.9),
                              size: context.wp(14).clamp(48.0, 64.0),
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                        Text(
                          internship.title,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            fontSize: context.sp(18).clamp(16.0, 22.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.5).clamp(4.0, 8.0)),
                        Text(
                          '${internship.batchNumber} • ${internship.duration}',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(13).clamp(11.0, 15.0),
                            color: AppColors.textMedium,
                          ),
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                        // Info grid
                        Row(
                          children: [
                            Expanded(
                              child: _InfoCell(
                                label: 'Start Date',
                                value: _formatDate(internship.startDate),
                              ),
                            ),
                            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                            Expanded(
                              child: _InfoCell(
                                label: 'End Date',
                                value: _formatDate(internship.endDate),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),
                        Row(
                          children: [
                            Expanded(
                              child: _InfoCell(
                                label: 'Mode',
                                value: internship.mode,
                              ),
                            ),
                            SizedBox(width: context.wp(3).clamp(8.0, 14.0)),
                            Expanded(
                              child: _InfoCell(
                                label: 'Mentor',
                                value: internship.mentorName ?? '—',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        Text(
                          'Overview',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
                        Text(
                          internship.overview,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(13).clamp(12.0, 15.0),
                            height: 1.5,
                            color: AppColors.textMedium,
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                        Text(
                          'Key Technologies',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: context.sp(14).clamp(13.0, 17.0),
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(8.0, 12.0)),
                        Wrap(
                          spacing: context.wp(2).clamp(6.0, 10.0),
                          runSpacing: context.hp(0.8).clamp(6.0, 10.0),
                          children: internship.keyTechnologies
                              .map(
                                (tech) => Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: context.wp(3.5).clamp(10.0, 14.0),
                                    vertical: context.hp(0.7).clamp(5.0, 8.0),
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    tech,
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.sp(12).clamp(11.0, 14.0),
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        SizedBox(height: context.hp(3).clamp(18.0, 28.0)),

                        SizedBox(
                          width: double.infinity,
                          height: context.hp(6).clamp(46.0, 56.0),
                          child: ElevatedButton(
                            onPressed: () =>
                                context.push(AppRoutes.internshipBatch),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.textInverse,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  context.wp(2.5).clamp(8.0, 12.0),
                                ),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'View Batch Information',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: context.sp(14).clamp(13.0, 16.0),
                              ),
                            ),
                          ),
                        ),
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

class _InfoCell extends StatelessWidget {
  final String label;
  final String value;

  const _InfoCell({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(11).clamp(10.0, 13.0),
              color: AppColors.textLight,
            ),
          ),
          SizedBox(height: context.hp(0.4).clamp(3.0, 6.0)),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: context.sp(13).clamp(12.0, 15.0),
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}