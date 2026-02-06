import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Notification list item — aligned with StyleCity Figma Notifications - Light Mode (node 444-4417).
/// Left: status dot (green = unread, grey = read). Right: message (optional bold parts) + timestamp.
class AppNotificationItem extends StatelessWidget {
  const AppNotificationItem({
    super.key,
    required this.message,
    required this.timestamp,
    this.isRead = false,
    this.boldSubstrings = const [],
    this.onTap,
  });

  final String message;
  final String timestamp;
  final bool isRead;
  /// Substrings of [message] to render in bold (e.g. ['appointment']).
  final List<String> boldSubstrings;
  final VoidCallback? onTap;

  static const double _dotSize = 8;
  static const double _spacing = 12;
  static const double _paddingV = 12;
  static const double _paddingH = 16;
  static const double _messageTimestampGap = 4;

  @override
  Widget build(BuildContext context) {
    final dotColor = isRead ? AppColors.light600 : AppColors.primary500;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: _paddingV, horizontal: _paddingH),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: _dotSize,
                height: _dotSize,
                margin: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                ),
              ),
              const SizedBox(width: _spacing),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildMessage(),
                    const SizedBox(height: _messageTimestampGap),
                    Text(
                      timestamp,
                      style: AppTextStyles.textT4Regular.copyWith(color: AppColors.text400),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessage() {
    if (boldSubstrings.isEmpty) {
      return Text(
        message,
        style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      );
    }
    final spans = _messageSpans(message, boldSubstrings);
    return RichText(
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
        children: spans,
      ),
    );
  }

  static List<TextSpan> _messageSpans(String text, List<String> boldSubstrings) {
    if (boldSubstrings.isEmpty) {
      return [TextSpan(text: text)];
    }
    final List<TextSpan> result = [];
    int start = 0;
    while (start < text.length) {
      int nextBoldStart = text.length;
      String? matchedBold;
      for (final sub in boldSubstrings) {
        final idx = text.indexOf(sub, start);
        if (idx >= 0 && idx < nextBoldStart) {
          nextBoldStart = idx;
          matchedBold = sub;
        }
      }
      if (matchedBold == null) {
        result.add(TextSpan(text: text.substring(start)));
        break;
      }
      if (nextBoldStart > start) {
        result.add(TextSpan(text: text.substring(start, nextBoldStart)));
      }
      result.add(TextSpan(
        text: matchedBold,
        style: AppTextStyles.textT3SemiBold.copyWith(color: AppColors.text900),
      ));
      start = nextBoldStart + matchedBold.length;
    }
    return result;
  }
}
