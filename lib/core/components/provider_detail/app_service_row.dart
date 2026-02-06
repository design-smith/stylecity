import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Service selection row — aligned with StyleCity Figma Provider Detail - Light Mode (node 324-4340).
/// Unselected: light grey bg/border. Selected: light green bg, green border. Label left, subtitle + optional price right, trailing down arrow.
class AppServiceRow extends StatelessWidget {
  const AppServiceRow({
    super.key,
    required this.label,
    this.subtitle,
    this.price,
    this.selected = false,
    this.onTap,
  });

  final String label;
  final String? subtitle;
  final String? price;
  final bool selected;
  final VoidCallback? onTap;

  static const double _radius = 12;
  static const double _paddingH = 16;
  static const double _paddingV = 14;
  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected ? AppColors.primary100 : AppColors.light400;
    final borderColor = selected ? AppColors.primary500 : AppColors.text200;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(_radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: _paddingH, vertical: _paddingV),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (subtitle != null) ...[
                Text(
                  subtitle!,
                  style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(width: 8),
              ],
              if (price != null) ...[
                Text(
                  price!,
                  style: AppTextStyles.textT3SemiBold.copyWith(color: AppColors.text900),
                ),
                const SizedBox(width: 8),
              ],
              Icon(AppIcons.strokeArrowDown, size: _iconSize, color: AppColors.text500),
            ],
          ),
        ),
      ),
    );
  }
}
