import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_brand_icons.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Phone number input — country code (flag + code + chevron) + text field (Figma 375-68).
/// Single bordered container; optional valid (green check) and error (red border + red X) states.
class AppPhoneInput extends StatelessWidget {
  const AppPhoneInput({
    super.key,
    this.controller,
    this.hintText = 'Enter number',
    this.countryCode = '+84',
    this.isError = false,
    this.isValid = false,
    this.onCountryTap,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final String hintText;
  final String countryCode;
  final bool isError;
  final bool isValid;
  final VoidCallback? onCountryTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  static const double _radius = 12;
  static const double _paddingH = 20;
  static const double _paddingV = 16;
  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final borderColor = isError ? AppColors.red500 : AppColors.text200;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.light400,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onCountryTap,
              borderRadius: BorderRadius.horizontal(left: Radius.circular(_radius - 1)),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: _paddingH, vertical: _paddingV),
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(color: borderColor, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppBrandIcons.flag(size: 20),
                    const SizedBox(width: 8),
                    Text(
                      countryCode,
                      style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
                    ),
                    const SizedBox(width: 4),
                    Icon(AppIcons.strokeArrowDown, size: _iconSize, color: AppColors.text900),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              keyboardType: TextInputType.phone,
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: true,
                fillColor: Colors.transparent,
                contentPadding: const EdgeInsets.symmetric(horizontal: _paddingH, vertical: _paddingV),
                suffixIcon: isError
                    ? Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Icon(Icons.close, size: _iconSize, color: AppColors.red500),
                      )
                    : isValid
                        ? Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: Icon(Icons.check_circle, size: _iconSize, color: AppColors.green500),
                          )
                        : null,
                suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 48),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
