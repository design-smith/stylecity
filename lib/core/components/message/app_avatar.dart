import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Avatar — aligned with StyleCity Figma Message - Light Mode (node 56-1136).
/// Circular image; optional green status dot (online) at bottom-right.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.child,
    this.size = 48,
    this.showOnlineStatus = false,
  });

  final Widget child;
  final double size;
  final bool showOnlineStatus;

  static const double _statusDotSize = 12;
  static const Color _statusColor = AppColors.green500;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipOval(
          child: SizedBox(
            width: size,
            height: size,
            child: child,
          ),
        ),
        if (showOnlineStatus)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: _statusDotSize,
              height: _statusDotSize,
              decoration: BoxDecoration(
                color: _statusColor,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
