import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Rating with icon + text — aligned with StyleCity Figma Rating/Icon + Text (node 276-1227).
/// One solid star (12px) + numeric value (e.g. "5.0"), text in yellow600 (#DB8827).
class AppRatingWithText extends StatelessWidget {
  const AppRatingWithText({
    super.key,
    this.value = 0,
    this.decimalPlaces = 1,
    this.starSize = 12,
    this.textStyle,
    this.color,
  }) : assert(value >= 0 && value <= 5, 'value must be between 0 and 5');

  final double value;
  final int decimalPlaces;
  final double starSize;
  final TextStyle? textStyle;
  final Color? color;

  static const Color _defaultColor = AppColors.yellow600; // #DB8827
  static const double _gap = 4;

  @override
  Widget build(BuildContext context) {
    final c = color ?? _defaultColor;
    final style = (textStyle ?? AppTextStyles.textT3Regular).copyWith(color: c);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.star,
          size: starSize,
          color: AppColors.yellow500, // Star is always yellow500 (#FFAB36)
        ),
        const SizedBox(width: _gap),
        Text(
          value.toStringAsFixed(decimalPlaces),
          style: style,
        ),
      ],
    );
  }
}
