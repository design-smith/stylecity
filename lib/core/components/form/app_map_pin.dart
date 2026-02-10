import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';

/// Map pin — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Pin icons with different states: selected (primary green), unselected (light grey),
/// and special states (checkered pattern for racing flag).
class AppMapPin extends StatelessWidget {
  const AppMapPin({
    super.key,
    required this.icon,
    this.selected = false,
    this.onTap,
    this.size = 48,
    this.isCheckered = false,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;
  final double size;
  final bool isCheckered;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected 
        ? AppColors.primary500 
        : AppColors.light600;
    final iconColor = selected 
        ? AppColors.white 
        : AppColors.text400;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size * 1.3, // Pin shape is taller
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Pin body
            CustomPaint(
              size: Size(size, size * 1.3),
              painter: _PinPainter(
                color: backgroundColor,
                isCheckered: isCheckered,
              ),
            ),
            // Icon
            Positioned(
              top: size * 0.15,
              child: Icon(
                icon,
                size: size * 0.45,
                color: iconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom painter for pin shape with optional checkered pattern.
class _PinPainter extends CustomPainter {
  _PinPainter({
    required this.color,
    this.isCheckered = false,
  });

  final Color color;
  final bool isCheckered;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final centerX = size.width / 2;
    final radius = size.width * 0.4;
    final pointY = size.height * 0.9;

    // Draw circular top
    path.addOval(Rect.fromCircle(
      center: Offset(centerX, radius),
      radius: radius,
    ));

    // Draw pointed bottom
    path.moveTo(centerX - radius * 0.6, radius * 1.5);
    path.lineTo(centerX, pointY);
    path.lineTo(centerX + radius * 0.6, radius * 1.5);
    path.close();

    if (isCheckered) {
      // Draw checkered pattern for racing flag pin
      _drawCheckeredPattern(canvas, size, centerX, radius);
    } else {
      canvas.drawPath(path, paint);
    }

    // Add shadow
    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.2), 4, false);
  }

  void _drawCheckeredPattern(Canvas canvas, Size size, double centerX, double radius) {
    final checkSize = radius * 0.3;
    final paint1 = Paint()..color = AppColors.text900;
    final paint2 = Paint()..color = AppColors.white;

    for (var i = 0; i < 3; i++) {
      for (var j = 0; j < 3; j++) {
        final x = centerX - radius + (i * checkSize);
        final y = radius - radius * 0.5 + (j * checkSize);
        final isEven = (i + j) % 2 == 0;
        final rect = Rect.fromLTWH(x, y, checkSize, checkSize);
        
        // Clip to circle
        final clipPath = Path()
          ..addOval(Rect.fromCircle(
            center: Offset(centerX, radius),
            radius: radius,
          ));
        
        canvas.save();
        canvas.clipPath(clipPath);
        canvas.drawRect(rect, isEven ? paint1 : paint2);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_PinPainter oldDelegate) => 
      color != oldDelegate.color || isCheckered != oldDelegate.isCheckered;
}

/// Map pin selector - grid of pins for selection.
class AppMapPinSelector extends StatelessWidget {
  const AppMapPinSelector({
    super.key,
    required this.selectedIndex,
    required this.onPinSelected,
    this.pins = const [
      MapPinData(icon: Icons.location_on, isCheckered: false),
      MapPinData(icon: Icons.location_on, isCheckered: false),
      MapPinData(icon: Icons.location_on, isCheckered: true),
      MapPinData(icon: Icons.location_on, isCheckered: true),
    ],
  });

  final int? selectedIndex;
  final ValueChanged<int> onPinSelected;
  final List<MapPinData> pins;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: List.generate(pins.length, (index) {
        final pin = pins[index];
        return AppMapPin(
          icon: pin.icon,
          selected: selectedIndex == index,
          isCheckered: pin.isCheckered,
          onTap: () => onPinSelected(index),
        );
      }),
    );
  }
}

/// Data class for map pin configuration.
class MapPinData {
  const MapPinData({
    required this.icon,
    this.isCheckered = false,
  });

  final IconData icon;
  final bool isCheckered;
}
