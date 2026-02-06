import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Design token effects — aligned with StyleCity Figma variables (drop shadows).
class AppShadows {
  AppShadows._();

  /// Soft Drop Shadow — color #1916320D, offset (0, 15), radius 30, spread 0
  static const List<BoxShadow> softDropShadow = [
    BoxShadow(
      color: AppColors.softDropShadowColor,
      offset: Offset(0, 15),
      blurRadius: 30,
      spreadRadius: 0,
    ),
  ];

  /// Rebecca Purple Drop Shadow — color #6155A608, offset (0, 0), radius 50, spread 0
  static const List<BoxShadow> rebeccaPurpleDropShadow = [
    BoxShadow(
      color: AppColors.rebeccaPurpleDropShadowColor,
      offset: Offset.zero,
      blurRadius: 50,
      spreadRadius: 0,
    ),
  ];
}
