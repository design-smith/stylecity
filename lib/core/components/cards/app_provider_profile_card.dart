import 'package:flutter/material.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_shadows.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Small provider profile card — avatar, name, address, rating, distance (Figma 276-1368).
/// Optional "Book" or "Message" button; optional favorite heart on avatar.
class AppProviderProfileCard extends StatelessWidget {
  const AppProviderProfileCard({
    super.key,
    required this.avatar,
    required this.name,
    required this.address,
    this.rating = 5.0,
    this.distance = '5 km',
    this.actionLabel = 'Book',
    this.showFavorite = false,
    this.onTap,
    this.onActionTap,
    this.onFavoriteTap,
  });

  final Widget avatar;
  final String name;
  final String address;
  final double rating;
  final String distance;
  final String actionLabel;
  final bool showFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;
  final VoidCallback? onFavoriteTap;

  static const double _radius = 12;
  static const double _avatarSize = 56;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipOval(
                  child: SizedBox(
                    width: _avatarSize,
                    height: _avatarSize,
                    child: avatar,
                  ),
                ),
                if (showFavorite)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          AppIcons.solidHeart,
                          size: 16,
                          color: AppColors.red500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text300),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (rating > 0)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        AppIcons.solidStar,
                        size: 16,
                        color: AppColors.yellow500,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating.toStringAsFixed(1),
                        style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
                      ),
                    ],
                  ),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      AppIcons.strokeLocation,
                      size: 14,
                      color: AppColors.text900,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      distance,
                      style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
                    ),
                  ],
                ),
                if (onActionTap != null) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 32,
                    child: AppButton(
                      variant: AppButtonVariant.primary,
                      size: AppButtonSize.small,
                      label: actionLabel,
                      onPressed: onActionTap,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
