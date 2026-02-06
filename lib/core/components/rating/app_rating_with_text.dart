import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Rating with icon + text — aligned with StyleCity Figma Rating/Icon + Text (node 276-1232).
/// One solid star + numeric value (e.g. "5.0"), both in gold (yellow500).
class AppRatingWithText extends StatelessWidget {
  const AppRatingWithText({
    super.key,
    this.value = 0,
    this.decimalPlaces = 1,
    this.starSize = 18,
    this.textStyle,
    this.color,
  }) : assert(value >= 0 && value <= 5, 'value must be between 0 and 5');

  final double value;
  final int decimalPlaces;
  final double starSize;
  final TextStyle? textStyle;
  final Color? color;

  static const Color _defaultColor = AppColors.yellow500;
  static const double _gap = 6;

  @override
  Widget build(BuildContext context) {
    final c = color ?? _defaultColor;
    final style = (textStyle ?? AppTextStyles.textT3Medium).copyWith(color: c);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.star, size: starSize, color: c),
        const SizedBox(width: _gap),
        Text(
          value.toStringAsFixed(decimalPlaces),
          style: style,
        ),
      ],
    );
  }
}
