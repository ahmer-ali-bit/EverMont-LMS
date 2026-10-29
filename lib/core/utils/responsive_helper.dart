import 'package:flutter/material.dart';

extension ResponsiveContext on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  /// Width percentage (capped on desktop to avoid massive layouts)
  double wp(double percent) => width * (percent / 100);

  /// Height percentage
  double hp(double percent) => height * (percent / 100);

  /// Scaled Font Size (capped scale factor for Web/Desktop readability)
  double sp(double size) {
    double scale = width / 375;
    if (scale > 1.2) scale = 1.2; // Strictly cap font scaling
    if (scale < 0.85) scale = 0.85;
    return size * scale;
  }

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width <= 1024;
  bool get isDesktop => width > 1024;

  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }
}
