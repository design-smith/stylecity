import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Group chat card — aligned with StyleCity Figma Message - Light Mode (node 56-1136).
/// Title, optional alert icon, last message, timestamp, avatars + badge; optional ellipsis menu.
class AppGroupChatCard extends StatelessWidget {
  const AppGroupChatCard({
    super.key,
    required this.title,
    required this.lastMessage,
    required this.timestamp,
    required this.avatars,
    this.badgeCount,
    this.showAlert = false,
    this.onTap,
    this.onMenuTap,
  });

  final String title;
  final String lastMessage;
  final String timestamp;
  final List<Widget> avatars;
  final String? badgeCount;
  final bool showAlert;
  final VoidCallback? onTap;
  final VoidCallback? onMenuTap;

  static const double _radius = 12;
  static const double _avatarSize = 28;
  static const int _maxStackedAvatars = 3;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(_radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            border: Border.all(color: AppColors.text200, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (showAlert)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Icon(Icons.error, size: 18, color: AppColors.red500),
                    ),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (onMenuTap != null)
                    IconButton(
                      onPressed: onMenuTap,
                      icon: Icon(AppIcons.strokeMore, size: 20, color: AppColors.text500),
                      style: IconButton.styleFrom(
                        minimumSize: const Size(32, 32),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                lastMessage,
                style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    timestamp,
                    style: AppTextStyles.textT4Regular.copyWith(color: AppColors.text500),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _StackedAvatars(avatars: avatars),
                      if (badgeCount != null) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primary300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            badgeCount!,
                            style: AppTextStyles.textT5SemiBold.copyWith(color: AppColors.text900),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StackedAvatars extends StatelessWidget {
  const _StackedAvatars({required this.avatars});

  final List<Widget> avatars;

  @override
  Widget build(BuildContext context) {
    final shown = avatars.take(AppGroupChatCard._maxStackedAvatars).toList();
    return SizedBox(
      width: AppGroupChatCard._avatarSize * 1.4 * shown.length,
      height: AppGroupChatCard._avatarSize,
      child: Stack(
        children: List.generate(shown.length, (i) {
          return Positioned(
            left: i * (AppGroupChatCard._avatarSize * 0.6),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
              child: ClipOval(
                child: SizedBox(
                  width: AppGroupChatCard._avatarSize,
                  height: AppGroupChatCard._avatarSize,
                  child: shown[i],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
