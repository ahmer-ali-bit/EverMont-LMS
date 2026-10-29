import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/internship_provider.dart';

class InternshipCertificateScreen extends StatelessWidget {
  const InternshipCertificateScreen({super.key});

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

    final startDateStr = internship != null
        ? _formatDate(internship.startDate)
        : '15 Jul 2026';
    final endDateStr = internship != null
        ? _formatDate(internship.endDate)
        : '15 Oct 2026';
    final courseTitle = internship?.title ?? 'Flutter App Development';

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
                  const AppBackHeader(title: 'Internship Certificate'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  // Certificate UI Container
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(4).clamp(14.0, 20.0)),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                        context.wp(3.5).clamp(12.0, 16.0),
                      ),
                      border: Border.all(color: AppColors.gold, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Header strip
                          Text(
                            'EVERMONT GLOBAL TECHNOLOGIES',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: context.sp(11).clamp(10.0, 13.0),
                              letterSpacing: 1.2,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),
                          Icon(
                            Icons.school_rounded,
                            color: AppColors.gold,
                            size: context.wp(8).clamp(28.0, 36.0),
                          ),
                          SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),

                          Text(
                            'Internship Completion',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: context.sp(14).clamp(12.0, 16.0),
                              color: AppColors.textDark,
                            ),
                          ),
                          Text(
                            'CERTIFICATE',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w800,
                              fontSize: context.sp(18).clamp(16.0, 22.0),
                              letterSpacing: 2,
                              color: AppColors.gold,
                            ),
                          ),
                          SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),

                          Text(
                            'This certifies that',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(11).clamp(10.0, 13.0),
                              color: AppColors.textLight,
                            ),
                          ),
                          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),

                          Text(
                            'Areej Khan',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: context.sp(20).clamp(18.0, 24.0),
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),

                          Container(
                            width: context.wp(30).clamp(100.0, 140.0),
                            height: 1,
                            color: AppColors.gold,
                          ),
                          SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),

                          Text(
                            'has successfully completed the internship program in',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(11).clamp(10.0, 13.0),
                              color: AppColors.textMedium,
                            ),
                          ),
                          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),

                          Text(
                            courseTitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: context.sp(15).clamp(13.0, 18.0),
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: context.hp(0.8).clamp(6.0, 10.0)),

                          Text(
                            'from $startDateStr to $endDateStr',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: context.sp(11).clamp(10.0, 13.0),
                              color: AppColors.textLight,
                            ),
                          ),
                          SizedBox(height: context.hp(2.5).clamp(16.0, 24.0)),

                          // Signatures Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    'Usman Ali',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.sp(11).clamp(10.0, 13.0),
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  Container(
                                    width: 80,
                                    height: 1,
                                    color: AppColors.border,
                                  ),
                                  Text(
                                    'Program Manager',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: context.sp(9).clamp(8.0, 11.0),
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    'EverMont Global',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                      fontSize: context.sp(11).clamp(10.0, 13.0),
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  Container(
                                    width: 80,
                                    height: 1,
                                    color: AppColors.border,
                                  ),
                                  Text(
                                    'Director',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: context.sp(9).clamp(8.0, 11.0),
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(3).clamp(20.0, 32.0)),

                  // Actions
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO(API): GET /api/certificates/download
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Downloading Certificate...'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.textInverse,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            context.wp(2.5).clamp(8.0, 12.0),
                          ),
                        ),
                      ),
                      child: Text(
                        'Download Certificate',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: context.sp(14).clamp(13.0, 16.0),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(10.0, 14.0)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton(
                      onPressed: () {
                        // TODO(API): Share certificate via platform share sheet
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Sharing certificate...'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        foregroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            context.wp(2.5).clamp(8.0, 12.0),
                          ),
                        ),
                      ),
                      child: Text(
                        'Share Certificate',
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