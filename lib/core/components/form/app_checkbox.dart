import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Checkbox — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Unchecked: white square, light grey border. Checked: solid green, white checkmark.
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.activeColor,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;
  final Color? activeColor;

  static const double _size = 24;
  static const double _radius = 4;

  @override
  Widget build(BuildContext context) {
    final color = activeColor ?? AppColors.primary500;

    return SizedBox(
      width: _size,
      height: _size,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onChanged != null ? () => onChanged!(!value) : null,
          borderRadius: BorderRadius.circular(_radius),
          child: Container(
            decoration: BoxDecoration(
              color: value ? color : AppColors.white,
              borderRadius: BorderRadius.circular(_radius),
              border: Border.all(
                color: value ? color : AppColors.text200,
                width: 1,
              ),
            ),
            alignment: Alignment.center,
            child: value
                ? const Icon(Icons.check, size: 16, color: AppColors.white)
                : null,
          ),
        ),
      ),
    );
  }
}
