import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Text input — aligned with StyleCity Figma Input - Light Mode (node 375-68).
/// Light grey fill, rounded corners; optional prefix/suffix icons; error (red border + X) and valid (green check) states.
class AppInput extends StatelessWidget {
  const AppInput({
    super.key,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.isError = false,
    this.isValid = false,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.obscureText = false,
  });

  final TextEditingController? controller;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isError;
  final bool isValid;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final bool obscureText;

  static const double _radius = 12;
  static const double _contentPaddingV = 16;
  static const double _contentPaddingH = 20;
  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: const BorderSide(color: AppColors.text200, width: 1),
    );
    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: const BorderSide(color: AppColors.primary500, width: 1),
    );
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: const BorderSide(color: AppColors.red500, width: 1),
    );

    Widget? effectiveSuffix = suffixIcon;
    if (isError) {
      effectiveSuffix = Icon(Icons.close, size: _iconSize, color: AppColors.red500);
    } else if (isValid) {
      effectiveSuffix = Icon(Icons.check_circle, size: _iconSize, color: AppColors.green500);
    }

    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
        filled: true,
        fillColor: AppColors.light400,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: _contentPaddingH,
          vertical: _contentPaddingV,
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: focusedBorder,
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
        disabledBorder: border,
        prefixIcon: prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(left: 16, right: 12),
                child: IconTheme.merge(
                  data: const IconThemeData(size: _iconSize, color: AppColors.text500),
                  child: prefixIcon!,
                ),
              )
            : null,
        prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 48),
        suffixIcon: effectiveSuffix != null
            ? Padding(
                padding: const EdgeInsets.only(right: 16, left: 12),
                child: (isError || isValid)
                    ? effectiveSuffix
                    : IconTheme.merge(
                        data: const IconThemeData(size: _iconSize, color: AppColors.text500),
                        child: effectiveSuffix,
                      ),
              )
            : null,
        suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 48),
      ),
    );
  }
}
