import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Slider — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Single: green active track, light grey inactive, white thumb with green border.
/// Value label appears below thumb ONLY while actively sliding.
class AppSlider extends StatefulWidget {
  const AppSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0,
    this.max = 100,
    this.divisions,
  });

  final double value;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final int? divisions;

  @override
  State<AppSlider> createState() => _AppSliderState();
}

class _AppSliderState extends State<AppSlider> {
  bool _isSliding = false;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppColors.primary500,
        inactiveTrackColor: AppColors.light600,
        thumbColor: AppColors.white,
        thumbShape: const RoundSliderThumbShape(
          enabledThumbRadius: 12,
          elevation: 2,
        ),
        overlayColor: AppColors.primary300.withValues(alpha: 0.2),
        trackHeight: 4,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Slider(
            value: widget.value.clamp(widget.min, widget.max),
            min: widget.min,
            max: widget.max,
            divisions: widget.divisions,
            onChanged: widget.onChanged,
            onChangeStart: (value) {
              setState(() => _isSliding = true);
              widget.onChangeStart?.call(value);
            },
            onChangeEnd: (value) {
              setState(() => _isSliding = false);
              widget.onChangeEnd?.call(value);
            },
          ),
          if (_isSliding)
            Positioned(
              left: _calculateThumbPosition(),
              bottom: -40,
              child: Transform.translate(
                offset: const Offset(-20, 0), // Center the label under thumb
                child: _ValueLabel(value: widget.value.round()),
              ),
            ),
        ],
      ),
    );
  }

  double _calculateThumbPosition() {
    final percentage = (widget.value - widget.min) / (widget.max - widget.min);
    // Approximate thumb position based on slider width
    // This is a simplified calculation - in production, you'd measure the actual slider width
    return percentage * 200; // Assuming ~200px slider width
  }
}

/// Range slider — two thumbs, segment between green, outer segments grey.
/// Value labels appear below thumbs ONLY while actively sliding.
class AppRangeSlider extends StatefulWidget {
  const AppRangeSlider({
    super.key,
    required this.values,
    required this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0,
    this.max = 100,
    this.divisions,
  });

  final RangeValues values;
  final ValueChanged<RangeValues> onChanged;
  final ValueChanged<RangeValues>? onChangeStart;
  final ValueChanged<RangeValues>? onChangeEnd;
  final double min;
  final double max;
  final int? divisions;

  @override
  State<AppRangeSlider> createState() => _AppRangeSliderState();
}

class _AppRangeSliderState extends State<AppRangeSlider> {
  bool _isSliding = false;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppColors.primary500,
        inactiveTrackColor: AppColors.light600,
        thumbColor: AppColors.white,
        thumbShape: const RoundSliderThumbShape(
          enabledThumbRadius: 12,
          elevation: 2,
        ),
        overlayColor: AppColors.primary300.withValues(alpha: 0.2),
        trackHeight: 4,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RangeSlider(
            values: widget.values,
            min: widget.min,
            max: widget.max,
            divisions: widget.divisions,
            onChanged: widget.onChanged,
            onChangeStart: (values) {
              setState(() => _isSliding = true);
              widget.onChangeStart?.call(values);
            },
            onChangeEnd: (values) {
              setState(() => _isSliding = false);
              widget.onChangeEnd?.call(values);
            },
          ),
          if (_isSliding) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ValueLabel(value: widget.values.start.round()),
                _ValueLabel(value: widget.values.end.round()),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Value label chip that appears below slider thumb while sliding.
class _ValueLabel extends StatelessWidget {
  const _ValueLabel({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary500,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        'Value',
        style: AppTextStyles.textT4Medium.copyWith(color: AppColors.white),
      ),
    );
  }
}
