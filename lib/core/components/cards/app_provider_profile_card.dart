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
  static const double _avatarSize = 64;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(_radius),
      shadowColor: AppColors.softDropShadowColor,
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(_radius),
            boxShadow: AppShadows.softDropShadow,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(_radius),
                    child: SizedBox(
                      width: _avatarSize,
                      height: _avatarSize,
                      child: avatar,
                    ),
                  ),
                  if (showFavorite)
                    Positioned(
                      top: -4,
                      right: -4,
                      child: GestureDetector(
                        onTap: onFavoriteTap,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            AppIcons.solidHeart,
                            size: 18,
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
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      address,
                      style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _Stars(rating: rating),
                        const SizedBox(width: 8),
                        Icon(
                          AppIcons.strokeLocation,
                          size: 14,
                          color: AppColors.text500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          distance,
                          style: AppTextStyles.textT4Regular.copyWith(color: AppColors.text500),
                        ),
                      ],
                    ),
                    if (onActionTap != null) ...[
                      const SizedBox(height: 10),
                      AppButton(
                        variant: AppButtonVariant.primary,
                        size: AppButtonSize.small,
                        label: actionLabel,
                        onPressed: onActionTap,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = i < rating.floor() || (i == rating.floor() && rating % 1 >= 0.5);
        return Icon(
          filled ? Icons.star : Icons.star_border,
          size: 16,
          color: AppColors.yellow500,
        );
      }),
    );
  }
}
