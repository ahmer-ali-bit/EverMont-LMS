import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../shared/widgets/app_back_header.dart';
import '../models/attendance_models.dart';
import '../providers/attendance_provider.dart';

class LeaveRequestScreen extends StatelessWidget {
  const LeaveRequestScreen({super.key});

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'Select date';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();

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
                  AppBackHeader(
                    title: 'Leave Request',
                    actions: [
                      GestureDetector(
                        onTap: () => context.push('/attendance/leave/requests'),
                        child: Text(
                          'View Requests',
                          style: TextStyle(
                            fontSize: context.sp(12).clamp(10.0, 14.0),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(3).clamp(18.0, 28.0)),

                  Text(
                    'Apply for Leave',
                    style: TextStyle(
                      fontSize: context.sp(16).clamp(14.0, 20.0),
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(2.5).clamp(14.0, 22.0)),

                  // Leave Type Dropdown
                  Text(
                    'Leave Type',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                  DropdownButtonFormField<LeaveType>(
                    initialValue: provider.selectedLeaveType,
                    hint: Text(
                      'Select Leave Type',
                      style: TextStyle(
                        fontSize: context.sp(12).clamp(10.0, 14.0),
                        fontFamily: 'Inter',
                        color: AppColors.textLight,
                      ),
                    ),
                    items: LeaveType.values
                        .map((t) => DropdownMenuItem(
                              value: t,
                              child: Text(
                                t.label,
                                style: TextStyle(
                                  fontSize: context.sp(12).clamp(10.0, 14.0),
                                  fontFamily: 'Inter',
                                  color: AppColors.textDark,
                                ),
                              ),
                            ))
                        .toList(),
                    onChanged: provider.setLeaveType,
                    decoration: InputDecoration(
                      fillColor: AppColors.surface,
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  // Start Date Picker
                  Text(
                    'Start Date',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                  GestureDetector(
                    onTap: () => provider.pickLeaveStartDate(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDate(provider.leaveStartDate),
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              fontFamily: 'Inter',
                              color: provider.leaveStartDate != null ? AppColors.textDark : AppColors.textLight,
                            ),
                          ),
                          const Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 18),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  // End Date Picker
                  Text(
                    'End Date',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                  GestureDetector(
                    onTap: () => provider.pickLeaveEndDate(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDate(provider.leaveEndDate),
                            style: TextStyle(
                              fontSize: context.sp(12).clamp(10.0, 14.0),
                              fontFamily: 'Inter',
                              color: provider.leaveEndDate != null ? AppColors.textDark : AppColors.textLight,
                            ),
                          ),
                          const Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 18),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(2).clamp(12.0, 18.0)),

                  // Reason Input
                  Text(
                    'Reason',
                    style: TextStyle(
                      fontSize: context.sp(12).clamp(10.0, 14.0),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: context.hp(0.8).clamp(4.0, 8.0)),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(context.wp(2.5).clamp(8.0, 12.0)),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: TextField(
                      controller: provider.leaveReasonController,
                      maxLines: 4,
                      style: TextStyle(
                        fontSize: context.sp(12).clamp(10.0, 14.0),
                        fontFamily: 'Inter',
                        color: AppColors.textDark,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(12),
                        hintText: 'Write reason for leave...',
                        hintStyle: TextStyle(
                          fontSize: context.sp(12).clamp(10.0, 14.0),
                          fontFamily: 'Inter',
                          color: AppColors.textLight,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(3.5).clamp(24.0, 36.0)),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(6).clamp(46.0, 56.0),
                    child: ElevatedButton(
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              if (provider.selectedLeaveType == null ||
                                  provider.leaveStartDate == null ||
                                  provider.leaveEndDate == null ||
                                  provider.leaveReasonController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                  content: Text('Please complete all form fields.'),
                                  backgroundColor: AppColors.error,
                                ));
                                return;
                              }
                              await provider.submitLeaveRequest();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                  content: Text('Leave request submitted successfully!'),
                                  backgroundColor: AppColors.success,
                                ));
                                context.pop();
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(context.wp(3).clamp(10.0, 14.0)),
                        ),
                      ),
                      child: provider.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              'Submit Request',
                              style: TextStyle(
                                fontSize: context.sp(14).clamp(12.0, 16.0),
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins',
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
}