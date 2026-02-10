import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Star rating — aligned with StyleCity Figma Rating/Icon/LightMode (79-2226), Rating/Small/LightMode (356-2779).
/// Filled stars = gold (yellow500); unfilled = solid light gray (light600).
/// Value 0–5 (double supported for half stars).
class AppRating extends StatelessWidget {
  const AppRating({
    super.key,
    this.value = 0,
    this.maxStars = 5,
    this.size = 20,
    this.filledColor,
    this.unfilledColor,
  }) : assert(value >= 0 && value <= maxStars, 'value must be between 0 and maxStars');

  final double value;
  final int maxStars;
  final double size;
  final Color? filledColor;
  final Color? unfilledColor;

  /// Small size — Figma Rating/Small/LightMode (10px stars, 14px spacing).
  static const double sizeSmall = 10;
  /// Default/medium size — Figma Rating/Icon/LightMode (12px stars, 15px spacing).
  static const double sizeMedium = 12;
  static const double sizeLarge = 16;

  static const Color _defaultFilled = AppColors.yellow500; // #FFAB36
  static const Color _defaultUnfilled = Color(0xFFEBEBEB);

  @override
  Widget build(BuildContext context) {
    final filled = filledColor ?? _defaultFilled;
    final unfilled = unfilledColor ?? _defaultUnfilled;
    // Figma spacing: 15px for 12px stars, 14px for 10px stars
    final spacing = size <= sizeSmall ? 4.0 : (size <= sizeMedium ? 3.0 : 4.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxStars, (i) {
        final starValue = i + 1.0;
        final isFilled = value >= starValue;
        final isHalf = value > i && value < starValue;
        return Padding(
          padding: EdgeInsets.only(right: i < maxStars - 1 ? spacing : 0),
          child: isHalf
              ? _HalfStar(size: size, filledColor: filled, unfilledColor: unfilled)
              : Icon(
                  Icons.star,
                  size: size,
                  color: isFilled ? filled : unfilled,
                ),
        );
      }),
    );
  }
}

class _HalfStar extends StatelessWidget {
  const _HalfStar({
    required this.size,
    required this.filledColor,
    required this.unfilledColor,
  });

  final double size;
  final Color filledColor;
  final Color unfilledColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Icon(Icons.star, size: size, color: unfilledColor),
          ClipRect(
            clipper: _HalfClipper(),
            child: Icon(Icons.star, size: size, color: filledColor),
          ),
        ],
      ),
    );
  }
}

class _HalfClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width * 0.5, size.height);

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) => false;
}
