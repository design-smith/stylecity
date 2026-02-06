import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Distance indicator — aligned with StyleCity Figma Distance/LightMode (node 278-2068).
/// Location pin icon + distance text (e.g. "5 km"), both in dark gray (text500).
class AppDistance extends StatelessWidget {
  const AppDistance({
    super.key,
    required this.distance,
    this.iconSize = 14,
    this.textStyle,
    this.color,
  });

  final String distance;
  final double iconSize;
  final TextStyle? textStyle;
  final Color? color;

  static const Color _defaultColor = AppColors.text500;
  static const double _gap = 4;

  @override
  Widget build(BuildContext context) {
    final c = color ?? _defaultColor;
    final style = (textStyle ?? AppTextStyles.textT4Regular).copyWith(color: c);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(AppIcons.strokeLocation, size: iconSize, color: c),
        const SizedBox(width: _gap),
        Text(distance, style: style),
      ],
    );
  }
}
