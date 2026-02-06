import 'package:flutter/material.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_shadows.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Package card — aligned with StyleCity Figma Provider Detail - Light Mode (node 324-4340).
/// Left: square image. Right: title, description, price, "Book Now" button. White bg, rounded, shadow.
class AppPackageCard extends StatelessWidget {
  const AppPackageCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
    this.onBookTap,
    this.onTap,
  });

  final Widget image;
  final String title;
  final String description;
  final String price;
  final VoidCallback? onBookTap;
  final VoidCallback? onTap;

  static const double _radius = 12;
  static const double _imageSize = 100;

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
              ClipRRect(
                borderRadius: BorderRadius.circular(_radius),
                child: SizedBox(
                  width: _imageSize,
                  height: _imageSize,
                  child: image,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      price,
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                    ),
                    const SizedBox(height: 10),
                    AppButton(
                      variant: AppButtonVariant.primary,
                      size: AppButtonSize.small,
                      label: 'Book Now',
                      onPressed: onBookTap,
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
}
