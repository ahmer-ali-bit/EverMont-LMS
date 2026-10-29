import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/internship_models.dart';
import '../providers/internship_provider.dart';

class InternshipCalendarScreen extends StatelessWidget {
  const InternshipCalendarScreen({super.key});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String _monthYearText(DateTime d) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InternshipProvider>();
    final currentMonth = provider.calendarMonth;
    final selectedDay = provider.selectedCalendarDay;

    final firstDayOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final daysInMonth =
        DateTime(currentMonth.year, currentMonth.month + 1, 0).day;
    final startingWeekday = firstDayOfMonth.weekday % 7; // 0 = Sun

    final selectedDayEvents = selectedDay != null
        ? provider.eventsForDay(selectedDay)
        : <CalendarEvent>[];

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
                  const AppBackHeader(title: 'Internship Calendar'),
                  SizedBox(height: context.hp(2).clamp(12.0, 20.0)),

                  // Month Header Navigation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left_rounded),
                        color: AppColors.textDark,
                        onPressed: provider.previousMonth,
                      ),
                      Text(
                        _monthYearText(currentMonth),
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: context.sp(16).clamp(14.0, 20.0),
                          color: AppColors.textDark,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right_rounded),
                        color: AppColors.textDark,
                        onPressed: provider.nextMonth,
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  // Weekday Header Row
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: context.hp(1).clamp(6.0, 10.0),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                        context.wp(2.5).clamp(8.0, 12.0),
                      ),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: const ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                              .map(
                                (day) => SizedBox(
                                  width: 36,
                                  child: Text(
                                    day,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                        // Calendar Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: startingWeekday + daysInMonth,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            childAspectRatio: 1.0,
                          ),
                          itemBuilder: (ctx, index) {
                            if (index < startingWeekday) {
                              return const SizedBox.shrink();
                            }
                            final dayNum = index - startingWeekday + 1;
                            final dayDate = DateTime(
                              currentMonth.year,
                              currentMonth.month,
                              dayNum,
                            );

                            final isSelected = selectedDay != null &&
                                selectedDay.year == dayDate.year &&
                                selectedDay.month == dayDate.month &&
                                selectedDay.day == dayDate.day;

                            final dayEvents = provider.eventsForDay(dayDate);

                            return GestureDetector(
                              onTap: () => provider.selectCalendarDay(dayDate),
                              child: Container(
                                margin: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '$dayNum',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        fontSize: 12,
                                        color: isSelected
                                            ? AppColors.textInverse
                                            : AppColors.textDark,
                                      ),
                                    ),
                                    if (dayEvents.isNotEmpty) ...[
                                      const SizedBox(height: 2),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: dayEvents.take(3).map((evt) {
                                          Color dotColor;
                                          switch (evt.type) {
                                            case CalendarEventType.taskDue:
                                              dotColor = AppColors.error;
                                              break;
                                            case CalendarEventType.projectDue:
                                              dotColor = AppColors.primary;
                                              break;
                                            case CalendarEventType.completed:
                                              dotColor = AppColors.success;
                                              break;
                                            case CalendarEventType.milestone:
                                              dotColor = AppColors.gold;
                                              break;
                                          }
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 1,
                                            ),
                                            width: 4,
                                            height: 4,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: isSelected
                                                  ? AppColors.textInverse
                                                  : dotColor,
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  // Legend
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _LegendItem(color: AppColors.error, label: 'Tasks Due'),
                      _LegendItem(color: AppColors.primary, label: 'Projects'),
                      _LegendItem(color: AppColors.gold, label: 'Milestone'),
                    ],
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // Selected Day Events or Upcoming Events
                  Text(
                    selectedDay != null
                        ? 'Events for ${_formatDate(selectedDay)}'
                        : 'Upcoming Events',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14).clamp(13.0, 17.0),
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(1).clamp(6.0, 10.0)),

                  if (selectedDay != null) ...[
                    if (selectedDayEvents.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: context.hp(2).clamp(12.0, 18.0),
                        ),
                        child: Text(
                          'No events for this date.',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: context.sp(13),
                            color: AppColors.textLight,
                          ),
                        ),
                      )
                    else
                      ...selectedDayEvents.map(
                        (evt) => _EventTile(
                          event: evt,
                          dateText: _formatDate(evt.date),
                        ),
                      ),
                  ] else ...[
                    ...provider.upcomingEvents.map(
                      (evt) => _EventTile(
                        event: evt,
                        dateText: _formatDate(evt.date),
                      ),
                    ),
                  ],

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

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: context.wp(1.5).clamp(4.0, 6.0)),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: context.sp(11).clamp(10.0, 13.0),
            color: AppColors.textMedium,
          ),
        ),
      ],
    );
  }
}

class _EventTile extends StatelessWidget {
  final CalendarEvent event;
  final String dateText;

  const _EventTile({required this.event, required this.dateText});

  @override
  Widget build(BuildContext context) {
    Color dotColor;
    switch (event.type) {
      case CalendarEventType.taskDue:
        dotColor = AppColors.error;
        break;
      case CalendarEventType.projectDue:
        dotColor = AppColors.primary;
        break;
      case CalendarEventType.completed:
        dotColor = AppColors.success;
        break;
      case CalendarEventType.milestone:
        dotColor = AppColors.gold;
        break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: context.hp(1).clamp(6.0, 10.0)),
      padding: EdgeInsets.all(context.wp(3.5).clamp(12.0, 16.0)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          SizedBox(width: context.wp(3).clamp(8.0, 12.0)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: context.sp(13).clamp(12.0, 15.0),
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  dateText,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: context.sp(11).clamp(10.0, 12.0),
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}