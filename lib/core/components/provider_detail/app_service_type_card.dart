import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Service type card — aligned with StyleCity Figma Provider Detail - Light Mode (node 324-4340).
/// Left: circular avatar. Right: title, subtitle ("1023 Booked"), price. Far right: radio (unselected grey / selected green check).
class AppServiceTypeCard extends StatelessWidget {
  const AppServiceTypeCard({
    super.key,
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.price,
    this.selected = false,
    this.onTap,
  });

  final Widget avatar;
  final String title;
  final String subtitle;
  final String price;
  final bool selected;
  final VoidCallback? onTap;

  static const double _radius = 12;
  static const double _avatarSize = 48;
  static const double _radioSize = 24;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected ? AppColors.primary500 : AppColors.text200;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(_radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(_radius),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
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
                    Text(
                      title,
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTextStyles.textT4Regular.copyWith(color: AppColors.text500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      price,
                      style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: _radioSize,
                height: _radioSize,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? AppColors.primary500 : Colors.transparent,
                    border: Border.all(
                      color: selected ? AppColors.primary500 : AppColors.text200,
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: selected
                      ? const Icon(Icons.check, size: 14, color: AppColors.white)
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
