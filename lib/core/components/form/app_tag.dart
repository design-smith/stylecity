import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Tag — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Selected: soft green bg, dark text, close icon. Unselected: light grey bg, lighter text, no close.
class AppTag extends StatelessWidget {
  const AppTag({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.onRemove,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  static const double _radius = 20;
  static const double _paddingH = 12;
  static const double _paddingV = 8;
  static const double _iconSize = 16;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected ? AppColors.primary300 : AppColors.light600;
    final textColor = selected ? AppColors.text900 : AppColors.text500;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(_radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: _paddingH, vertical: _paddingV),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTextStyles.textT3Regular.copyWith(color: textColor),
              ),
              if (selected && onRemove != null) ...[
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onRemove,
                  child: Icon(Icons.close, size: _iconSize, color: textColor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
