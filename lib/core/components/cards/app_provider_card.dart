import 'package:flutter/material.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_shadows.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Large provider card — hero image, name, address, rating, distance (Figma 276-1368).
/// Optional "Book" button overlay on top-right of image.
class AppProviderCard extends StatelessWidget {
  const AppProviderCard({
    super.key,
    required this.image,
    required this.name,
    required this.address,
    this.rating = 5.0,
    this.distance = '5 km',
    this.showBookButton = true,
    this.onTap,
    this.onBookTap,
  });

  final Widget image;
  final String name;
  final String address;
  final double rating;
  final String distance;
  final bool showBookButton;
  final VoidCallback? onTap;
  final VoidCallback? onBookTap;

  static const double _radius = 20;
  static const double _imageHeight = 112;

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
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(_radius),
            boxShadow: AppShadows.softDropShadow,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(_radius)),
                    child: SizedBox(
                      height: _imageHeight,
                      width: double.infinity,
                      child: image,
                    ),
                  ),
                  if (showBookButton && onBookTap != null)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: AppButton(
                        variant: AppButtonVariant.primary,
                        size: AppButtonSize.small,
                        label: 'Book',
                        onPressed: onBookTap,
                      ),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 15),
                        _Stars(rating: rating),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            address,
                            style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text300),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Icon(
                          AppIcons.strokeLocation,
                          size: 13,
                          color: AppColors.text900,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          distance,
                          style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
                        ),
                      ],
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

class _Stars extends StatelessWidget {
  const _Stars({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Padding(
          padding: EdgeInsets.only(left: i > 0 ? 3 : 0),
          child: Icon(
            AppIcons.solidStar,
            size: 12,
            color: AppColors.yellow500,
          ),
        );
      }),
    );
  }
}
