import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Switch — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Off: light grey track, white thumb left. On: solid green track, white thumb right.
class AppSwitch extends StatelessWidget {
  const AppSwitch({
    super.key,
    required this.value,
    this.onChanged,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppColors.primary500,
      activeThumbColor: AppColors.white,
      inactiveThumbColor: AppColors.white,
      inactiveTrackColor: AppColors.light600,
    );
  }
}
