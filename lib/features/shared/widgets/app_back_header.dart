import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:evermont_lms/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBackHeader extends StatelessWidget {
  final String title;
  final List<Widget>? actions;

  const AppBackHeader({
    super.key,
    required this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = context.wp(5).clamp(18.0, 26.0);

    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: iconSize,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(width: context.wp(3).clamp(8.0, 16.0)),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: context.sp(16).clamp(14.0, 22.0),
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
              color: AppColors.textDark,
            ),
          ),
        ),
        if (actions != null) ...actions!,
      ],
    );
  }
}
