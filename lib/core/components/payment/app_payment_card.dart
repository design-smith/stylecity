import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Payment method row — aligned with StyleCity Figma Payment - Light Mode (node 404-134).
/// Three variants: [navigational] (chevron), [unselected] (grey bg + radio outline), [selected] (green border + radio check).
class AppPaymentCard extends StatelessWidget {
  const AppPaymentCard({
    super.key,
    required this.leading,
    required this.label,
    this.variant = AppPaymentCardVariant.selected,
    this.onTap,
  });

  final Widget leading;
  final String label;
  final AppPaymentCardVariant variant;
  final VoidCallback? onTap;

  static const double _radius = 12;
  static const double _paddingH = 16;
  static const double _paddingV = 14;
  static const double _iconSize = 24;
  static const double _radioSize = 24;

  @override
  Widget build(BuildContext context) {
    final isNavigational = variant == AppPaymentCardVariant.navigational;
    final isSelected = variant == AppPaymentCardVariant.selected;
    final isUnselected = variant == AppPaymentCardVariant.unselected;

    final backgroundColor = isUnselected ? AppColors.light400 : AppColors.white;
    final borderColor = isSelected ? AppColors.primary500 : Colors.transparent;
    final labelColor = isSelected
        ? AppColors.primary500
        : isUnselected
            ? AppColors.text500
            : AppColors.text900;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(_radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: _paddingH, vertical: _paddingV),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_radius),
            border: borderColor != Colors.transparent
                ? Border.all(color: borderColor, width: 1)
                : null,
          ),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.textT2SemiBold.copyWith(color: labelColor),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isNavigational)
                Icon(
                  AppIcons.strokeChevronRight,
                  size: _iconSize,
                  color: AppColors.text400,
                )
              else
                _RadioIndicator(selected: isSelected),
            ],
          ),
        ),
      ),
    );
  }
}

enum AppPaymentCardVariant {
  /// Navigate to details / manage — white bg, chevron right.
  navigational,

  /// Option not selected — light grey bg, outline radio.
  unselected,

  /// Option selected — white bg, green border, filled radio with check.
  selected,
}

class _RadioIndicator extends StatelessWidget {
  const _RadioIndicator({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppPaymentCard._radioSize,
      height: AppPaymentCard._radioSize,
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
    );
  }
}
