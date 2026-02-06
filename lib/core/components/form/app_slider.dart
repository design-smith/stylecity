import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Slider — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Single: green active track, light grey inactive, white thumb with green border. Optional value label below thumb.
class AppSlider extends StatelessWidget {
  const AppSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 100,
    this.divisions,
    this.showValueLabel = false,
  });

  final double value;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;
  final int? divisions;
  final bool showValueLabel;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppColors.primary500,
        inactiveTrackColor: AppColors.light600,
        thumbColor: AppColors.white,
        overlayColor: AppColors.primary300.withValues(alpha: 0.2),
        trackHeight: 4,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
          if (showValueLabel) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary500,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                value.round().toString(),
                style: AppTextStyles.textT4Medium.copyWith(color: AppColors.white),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Range slider — two thumbs, segment between green, outer segments grey.
class AppRangeSlider extends StatelessWidget {
  const AppRangeSlider({
    super.key,
    required this.values,
    required this.onChanged,
    this.min = 0,
    this.max = 100,
    this.divisions,
    this.showValueLabels = false,
  });

  final RangeValues values;
  final ValueChanged<RangeValues> onChanged;
  final double min;
  final double max;
  final int? divisions;
  final bool showValueLabels;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppColors.primary500,
        inactiveTrackColor: AppColors.light600,
        thumbColor: AppColors.white,
        overlayColor: AppColors.primary300.withValues(alpha: 0.2),
        trackHeight: 4,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RangeSlider(
            values: values,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
          if (showValueLabels) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ValueChip(value: values.start.round()),
                _ValueChip(value: values.end.round()),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ValueChip extends StatelessWidget {
  const _ValueChip({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary500,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        value.toString(),
        style: AppTextStyles.textT4Medium.copyWith(color: AppColors.white),
      ),
    );
  }
}
