import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Chat bubble — aligned with StyleCity Figma Message - Light Mode (node 56-1136).
/// Received: left-aligned, light grey. Sent: right-aligned, light teal/green.
class AppChatBubble extends StatelessWidget {
  const AppChatBubble({
    super.key,
    required this.child,
    this.isSent = false,
  });

  final Widget child;
  final bool isSent;

  static const double _radius = 16;
  static const double _horizontalPadding = 16;
  static const double _verticalPadding = 12;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isSent ? AppColors.primary300 : AppColors.light600;
    final alignment = isSent ? Alignment.centerRight : Alignment.centerLeft;

    return Align(
      alignment: alignment,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.75),
        padding: const EdgeInsets.symmetric(
          horizontal: _horizontalPadding,
          vertical: _verticalPadding,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(_radius),
            topRight: const Radius.circular(_radius),
            bottomLeft: Radius.circular(isSent ? _radius : 4),
            bottomRight: Radius.circular(isSent ? 4 : _radius),
          ),
        ),
        child: child,
      ),
    );
  }
}

/// Text chat bubble — wraps text in AppChatBubble with body style.
class AppChatBubbleText extends StatelessWidget {
  const AppChatBubbleText({
    super.key,
    required this.text,
    this.isSent = false,
  });

  final String text;
  final bool isSent;

  @override
  Widget build(BuildContext context) {
    return AppChatBubble(
      isSent: isSent,
      child: Text(
        text,
        style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
      ),
    );
  }
}
