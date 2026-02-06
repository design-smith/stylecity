import 'package:flutter/material.dart';
import 'package:stylecity/core/components/rating/app_rating.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_shadows.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Review card — aligned with StyleCity Figma Provider Detail - Light Mode (node 324-4340).
/// Avatar, name + time, optional star rating, body text, optional images below. White bg, rounded, shadow.
/// For response: set [showRating] false (no stars).
class AppReviewCard extends StatelessWidget {
  const AppReviewCard({
    super.key,
    required this.avatar,
    required this.authorName,
    required this.timeAgo,
    required this.body,
    this.rating,
    this.attachedImages,
  });

  final Widget avatar;
  final String authorName;
  final String timeAgo;
  final String body;
  final double? rating;
  final List<Widget>? attachedImages;

  static const double _radius = 12;
  static const double _avatarSize = 40;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: AppShadows.softDropShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipOval(
                child: SizedBox(
                  width: _avatarSize,
                  height: _avatarSize,
                  child: avatar,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            authorName,
                            style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          timeAgo,
                          style: AppTextStyles.textT4Regular.copyWith(color: AppColors.text500),
                        ),
                      ],
                    ),
                    if (rating != null) ...[
                      const SizedBox(height: 6),
                      AppRating(value: rating!, size: AppRating.sizeSmall),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            body,
            style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
          ),
          if (attachedImages != null && attachedImages!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: attachedImages!
                  .map((w) => ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 72,
                          height: 72,
                          child: w,
                        ),
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
