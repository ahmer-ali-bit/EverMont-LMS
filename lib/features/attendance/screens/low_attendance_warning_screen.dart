import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';

class LowAttendanceWarningScreen extends StatelessWidget {
  const LowAttendanceWarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                children: [
                  const AppBackHeader(title: ''),
                  const Spacer(),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(context.wp(6).clamp(18.0, 26.0)),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(context.wp(4).clamp(12.0, 20.0)),
                      border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          size: context.wp(16).clamp(52.0, 72.0),
                          color: AppColors.error,
                        ),
                        SizedBox(height: context.hp(2).clamp(12.0, 18.0)),
                        Text(
                          'Low Attendance Alert',
                          style: TextStyle(
                            fontSize: context.sp(18).clamp(16.0, 22.0),
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                            color: AppColors.error,
                          ),
                        ),
                        SizedBox(height: context.hp(1.5).clamp(8.0, 14.0)),
                        Text(
                          'Your overall attendance is 68%, which is below the required 75%.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 14.0),
                            fontFamily: 'Inter',
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(height: context.hp(2.5).clamp(14.0, 20.0)),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Tips to improve:',
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),
                        _tipBullet(context, 'Attend all scheduled classes without fail'),
                        _tipBullet(context, 'Inform in advance for any unavoidable leave'),
                        _tipBullet(context, 'Complete missed work and catch up with mentors'),
                      ],
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: () => context.push('/attendance/overall'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
                      ),
                      child: Text(
                        'View Attendance Details',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(1.5).clamp(8.0, 12.0)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: OutlinedButton(
                      onPressed: () => context.push('/profile/help'),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0))),
                      ),
                      child: Text(
                        'Contact Support',
                        style: TextStyle(
                          fontSize: context.sp(14).clamp(12.0, 16.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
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

  Widget _tipBullet(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(0.8).clamp(4.0, 8.0)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.error)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: context.sp(11).clamp(9.0, 13.0),
                fontFamily: 'Inter',
                color: AppColors.textMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}