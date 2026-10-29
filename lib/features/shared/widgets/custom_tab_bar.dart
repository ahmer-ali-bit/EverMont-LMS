import 'package:evermont_lms/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;
  final bool isFilled;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChanged,
    this.isFilled = true,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(context.wp(2).clamp(6.0, 12.0));
    final tabHeight = context.hp(4.5).clamp(34.0, 44.0);
    final fontSize = context.sp(12).clamp(10.0, 15.0);

    if (isFilled) {
      return Container(
        height: tabHeight,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: borderRadius,
        ),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = selectedIndex == index;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTabChanged(index),
                child: Container(
                  height: tabHeight,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    borderRadius: borderRadius,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: isSelected ? Colors.white : AppColors.textMedium,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      );
    }

    // Underline style
    return Row(
      children: List.generate(tabs.length, (index) {
        final isSelected = selectedIndex == index;
        return Expanded(
          child: GestureDetector(
            onTap: () => onTabChanged(index),
            child: Container(
              padding: EdgeInsets.only(bottom: context.hp(1).clamp(4.0, 10.0)),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                tabs[index],
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  fontFamily: 'Poppins',
                  color: isSelected ? AppColors.primary : AppColors.textLight,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
