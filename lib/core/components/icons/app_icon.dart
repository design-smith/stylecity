import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Design system icon — token-based size and color (Figma node 42-303).
/// Use [AppIcons] for stroke/solid icon data; use this widget to render with tokens.
class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.icon,
    this.size = AppIconSize.medium,
    this.color,
  });

  final IconData icon;
  final AppIconSize size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size.pixels,
      color: color ?? AppColors.text900,
    );
  }
}

enum AppIconSize {
  small(16),
  medium(20),
  large(24);

  const AppIconSize(this.pixels);
  final double pixels;
}
