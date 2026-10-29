import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../providers/attendance_provider.dart';
import '../models/attendance_models.dart';

class MonthlyCalendarScreen extends StatelessWidget {
  const MonthlyCalendarScreen({super.key});

  String _monthName(int m) => ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][m - 1];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    final month = provider.calendarMonth;
    
    final firstDay = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final firstWeekday = firstDay.weekday % 7; 
    final totalCells = firstWeekday + daysInMonth;
    final rowCount = (totalCells / 7).ceil();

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
                children: [
                  const AppBackHeader(title: 'Monthly Attendance'),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(icon: const Icon(Icons.chevron_left), onPressed: provider.previousMonth),
                      Text(
                        '${_monthName(month.month)} ${month.year}',
                        style: TextStyle(
                          fontSize: context.sp(16).clamp(14.0, 18.0),
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: AppColors.textDark,
                        ),
                      ),
                      IconButton(icon: const Icon(Icons.chevron_right), onPressed: provider.nextMonth),
                    ],
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].map((d) => 
                      SizedBox(
                        width: context.wp(10).clamp(36.0, 48.0),
                        child: Text(
                          d,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: context.sp(11).clamp(9.0, 13.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: AppColors.textMedium,
                          ),
                        ),
                      )
                    ).toList(),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 12.0)),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: rowCount * 7,
                    itemBuilder: (context, index) {
                      if (index < firstWeekday || index >= totalCells) {
                        return const SizedBox();
                      }
                      final day = index - firstWeekday + 1;
                      final date = DateTime(month.year, month.month, day);
                      final isToday = DateTime.now().year == date.year && DateTime.now().month == date.month && DateTime.now().day == date.day;
                      final status = provider.statusForDay(date);

                      Color? bgColor;
                      Color textColor = AppColors.textDark;
                      if (status != null) {
                        switch (status) {
                          case AttendanceStatus.present: bgColor = AppColors.success.withValues(alpha: 0.2); textColor = AppColors.success; break;
                          case AttendanceStatus.absent: bgColor = AppColors.error.withValues(alpha: 0.2); textColor = AppColors.error; break;
                          case AttendanceStatus.late: bgColor = AppColors.warning.withValues(alpha: 0.2); textColor = AppColors.warning; break;
                          case AttendanceStatus.leave: bgColor = AppColors.gold.withValues(alpha: 0.2); textColor = AppColors.gold; break;
                        }
                      }

                      return GestureDetector(
                        onTap: () => provider.selectDay(date),
                        child: Container(
                          margin: EdgeInsets.all(context.wp(1).clamp(4.0, 6.0)),
                          decoration: BoxDecoration(
                            color: bgColor ?? Colors.transparent,
                            shape: BoxShape.circle,
                            border: isToday ? Border.all(color: AppColors.primary, width: 1.5) : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '$day',
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                              fontFamily: 'Inter',
                              color: textColor,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),
                  Wrap(
                    spacing: context.wp(4).clamp(12.0, 16.0),
                    runSpacing: context.hp(1).clamp(6.0, 10.0),
                    alignment: WrapAlignment.center,
                    children: [
                      _legendDot(context, 'Present', AppColors.success),
                      _legendDot(context, 'Absent', AppColors.error),
                      _legendDot(context, 'Late', AppColors.warning),
                      _legendDot(context, 'Leave', AppColors.gold),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _legendDot(BuildContext context, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: context.wp(2.5).clamp(8.0, 12.0), color: color),
        SizedBox(width: context.wp(1.5).clamp(4.0, 8.0)),
        Text(
          label,
          style: TextStyle(
            fontSize: context.sp(11).clamp(9.0, 13.0),
            fontFamily: 'Inter',
            color: AppColors.textMedium,
          ),
        ),
      ],
    );
  }
}