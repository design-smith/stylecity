import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Search bar — aligned with StyleCity Figma (node 270-931).
/// Pill-shaped, light background; leading search icon, placeholder, trailing filter icon.
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    this.controller,
    this.hintText = 'Search by Salons',
    this.onChanged,
    this.onFilterTap,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterTap;
  final ValueChanged<String>? onSubmitted;

  static const double height = 48;
  static const double _radius = 24; // pill-like
  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.light400,
        borderRadius: BorderRadius.circular(_radius),
      ),
      child: Material(
        color: Colors.transparent,
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          style: AppTextStyles.textT2Regular.copyWith(color: AppColors.text900),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.textT2Regular.copyWith(color: AppColors.text400),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            prefixIcon: Icon(
              AppIcons.strokeSearch,
              size: _iconSize,
              color: AppColors.text400,
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 48,
            ),
            suffixIcon: onFilterTap != null
                ? IconButton(
                    onPressed: onFilterTap,
                    icon: Icon(
                      AppIcons.strokeFilter,
                      size: _iconSize,
                      color: AppColors.text900,
                    ),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(44, 48),
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  )
                : null,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 48,
            ),
          ),
        ),
      ),
    );
  }
}
