import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Dropdown/Select input — aligned with StyleCity Figma Input design.
/// Light grey fill, rounded corners, dropdown arrow on right.
/// Displays selected value or hint text; opens bottom sheet or modal for selection.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.hintText,
    this.itemBuilder,
    this.isError = false,
  });

  final T? value;
  final List<T> items;
  final ValueChanged<T?>? onChanged;
  final String? hintText;
  final String Function(T)? itemBuilder;
  final bool isError;

  static const double _radius = 12;
  static const double _paddingH = 20;
  static const double _paddingV = 16;
  static const double _iconSize = 20;

  String _displayValue(T? item) {
    if (item == null) return hintText ?? '';
    if (itemBuilder != null) return itemBuilder!(item);
    return item.toString();
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = isError ? AppColors.red500 : AppColors.text200;

    return InkWell(
      onTap: onChanged != null
          ? () => _showSelectionBottomSheet(context)
          : null,
      borderRadius: BorderRadius.circular(_radius),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.light400,
          borderRadius: BorderRadius.circular(_radius),
          border: Border.all(color: borderColor, width: 1),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: _paddingH,
          vertical: _paddingV,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _displayValue(value),
                style: AppTextStyles.textT3Regular.copyWith(
                  color: value == null ? AppColors.text500 : AppColors.text900,
                ),
              ),
            ),
            Icon(
              AppIcons.strokeArrowDown,
              size: _iconSize,
              color: AppColors.text900,
            ),
          ],
        ),
      ),
    );
  }

  void _showSelectionBottomSheet(BuildContext context) {
    showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.text200,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            ...items.map((item) {
              final isSelected = item == value;
              return InkWell(
                onTap: () {
                  onChanged?.call(item);
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary100 : Colors.transparent,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _displayValue(item),
                          style: AppTextStyles.textT2Regular.copyWith(
                            color: isSelected ? AppColors.primary500 : AppColors.text900,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          AppIcons.strokeCheck,
                          size: 20,
                          color: AppColors.primary500,
                        ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
