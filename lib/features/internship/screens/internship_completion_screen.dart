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

class InternshipCompletionScreen extends StatelessWidget {
  const InternshipCompletionScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InternshipProvider>();
    final list = provider.completedInternships;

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
                  const AppBackHeader(title: 'Internship Completion'),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  // Trophy Image
                  Center(
                    child: Image.asset(
                      'assets/images/quiz result.png',
                      height: context.hp(22).clamp(130.0, 175.0),
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.emoji_events_rounded,
                        size: 80,
                        color: AppColors.gold,
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(10.0, 16.0)),

                  Center(
                    child: Text(
                      'Congratulations!',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: context.sp(22).clamp(18.0, 26.0),
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(0.5).clamp(3.0, 6.0)),
                  Center(
                    child: Text(
                      'You have successfully completed your internship.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: context.sp(13).clamp(12.0, 15.0),
                        color: AppColors.textMedium,
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2.5).clamp(16.0, 24.0)),

                  Text(
                    'Completed Internships',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14).clamp(13.0, 17.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  ...list.map(
                    (item) => _CompletionCard(
                      item: item,
                      startDateText: _formatDate(item.startDate),
                      endDateText: _formatDate(item.endDate),
                    ),
                  ),

                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton(
                      onPressed: () => context.go(AppRoutes.home),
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
                        'Back to Dashboard',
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

class _CompletionCard extends StatelessWidget {
  final CompletedInternship item;
  final String startDateText;
  final String endDateText;

  const _CompletionCard({
    required this.item,
    required this.startDateText,
    required this.endDateText,
  });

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    fontSize: context.sp(15).clamp(13.0, 18.0),
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(2.5).clamp(8.0, 12.0),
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
          SizedBox(height: context.hp(0.3).clamp(2.0, 4.0)),
          Text(
            item.batchName,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(12).clamp(11.0, 14.0),
              color: AppColors.textLight,
            ),
          ),
          SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),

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
          SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),

          Text(
            '$startDateText - $endDateText',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: context.sp(11).clamp(10.0, 13.0),
              color: AppColors.textLight,
            ),
          ),
          SizedBox(height: context.hp(1.2).clamp(8.0, 12.0)),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                if (item.isCompleted) {
                  context.push(AppRoutes.internshipCertificate);
                } else {
                  context.push(AppRoutes.internshipDetails);
                }
              },
              child: Text(
                item.isCompleted ? 'View Certificate →' : 'View Details →',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: context.sp(12).clamp(11.0, 14.0),
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}