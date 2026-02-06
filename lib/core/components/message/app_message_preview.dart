import 'package:flutter/material.dart';
import 'package:stylecity/core/components/message/app_avatar.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Message preview row — aligned with StyleCity Figma Message - Light Mode (node 56-1136).
/// Avatar (left), name + preview (middle), timestamp + optional unread badge (right).
class AppMessagePreview extends StatelessWidget {
  const AppMessagePreview({
    super.key,
    required this.avatar,
    required this.name,
    required this.preview,
    required this.timestamp,
    this.unreadCount,
    this.onTap,
  });

  final Widget avatar;
  final String name;
  final String preview;
  final String timestamp;
  final int? unreadCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppAvatar(size: 48, child: avatar),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      preview,
                      style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    timestamp,
                    style: AppTextStyles.textT4Regular.copyWith(color: AppColors.text500),
                  ),
                  if (unreadCount != null && unreadCount! > 0) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: const BoxDecoration(
                        color: AppColors.red500,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Text(
                        unreadCount! > 99 ? '99+' : unreadCount.toString(),
                        style: AppTextStyles.textT5SemiBold.copyWith(color: AppColors.white),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
