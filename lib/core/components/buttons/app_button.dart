import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Design system button — aligned with StyleCity Figma (node 276-1238).
/// Variants: primary (green), primaryRed, outline. Sizes: small, medium, big.
/// Supports leading icon, trailing icon, or icon-only (when [label] is null and [icon] is set).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.variant,
    this.size = AppButtonSize.medium,
    this.label,
    this.icon,
    this.leadingIcon,
    this.trailingIcon,
    this.onPressed,
    this.isCircular = false,
  }) : assert(
         label != null || icon != null,
         'Either label or icon must be provided',
       );

  final AppButtonVariant variant;
  final AppButtonSize size;
  final String? label;
  final Widget? icon;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final VoidCallback? onPressed;
  final bool isCircular;

  bool get _isIconOnly => label == null && icon != null;

  @override
  Widget build(BuildContext context) {
    final (backgroundColor, foregroundColor, borderColor) = _resolveColors();
    final (height, horizontalPadding) = _resolveSizing();
    final borderRadius = isCircular && _isIconOnly
        ? BorderRadius.circular(height / 2)
        : BorderRadius.circular(15);

    if (_isIconOnly) {
      return Material(
        color: backgroundColor,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onPressed,
          borderRadius: borderRadius,
          child: Container(
            width: height,
            height: height,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              border: borderColor != null
                  ? Border.all(color: borderColor, width: 1)
                  : null,
            ),
            child: IconTheme.merge(
              data: IconThemeData(color: foregroundColor, size: _iconSize),
              child: icon!,
            ),
          ),
        ),
      );
    }

    final textStyle = size == AppButtonSize.small
        ? AppTextStyles.textT3SemiBold.copyWith(color: foregroundColor)
        : (size == AppButtonSize.medium
            ? AppTextStyles.textT2SemiBold.copyWith(color: foregroundColor)
            : AppTextStyles.textT1SemiBold.copyWith(color: foregroundColor));

    return Material(
      color: backgroundColor,
      borderRadius: borderRadius,
      child: InkWell(
        onTap: onPressed,
        borderRadius: borderRadius,
        child: Container(
          height: height,
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: borderColor != null
                ? Border.all(color: borderColor, width: 1)
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                IconTheme.merge(
                  data: IconThemeData(color: foregroundColor, size: _iconSize),
                  child: leadingIcon!,
                ),
                const SizedBox(width: 8),
              ],
              Text(label!, style: textStyle),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                IconTheme.merge(
                  data: IconThemeData(color: foregroundColor, size: _iconSize),
                  child: trailingIcon!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  double get _iconSize {
    switch (size) {
      case AppButtonSize.small:
        return 16;
      case AppButtonSize.medium:
        return 20;
      case AppButtonSize.big:
        return 24;
    }
  }

  (Color, Color, Color?) _resolveColors() {
    switch (variant) {
      case AppButtonVariant.primary:
        return (AppColors.primary500, AppColors.white, null);
      case AppButtonVariant.primaryRed:
        return (AppColors.red500, AppColors.white, null);
      case AppButtonVariant.outline:
        return (Colors.transparent, AppColors.text900, AppColors.text600);
    }
  }

  (double, double) _resolveSizing() {
    switch (size) {
      case AppButtonSize.small:
        return (32, 16);
      case AppButtonSize.medium:
        return (40, 20);
      case AppButtonSize.big:
        return (58, 33);
    }
  }
}

enum AppButtonVariant { primary, primaryRed, outline }

enum AppButtonSize { small, medium, big }
