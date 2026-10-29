import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: context.sp(14).clamp(12.0, 18.0),
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
            color: AppColors.textDark,
          ),
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionText!,
              style: TextStyle(
                fontSize: context.sp(12).clamp(10.0, 15.0),
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }
}
