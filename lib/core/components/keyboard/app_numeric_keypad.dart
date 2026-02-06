import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Numeric keypad — aligned with StyleCity Figma Keyboard (node 68-1160).
/// 3x3 digits with letter sublabels, bottom row: 0 + backspace. Light/dark mode.
class AppNumericKeypad extends StatelessWidget {
  const AppNumericKeypad({
    super.key,
    this.isLight = true,
    this.onKeyPressed,
    this.onBackspacePressed,
  });

  final bool isLight;
  final ValueChanged<String>? onKeyPressed;
  final VoidCallback? onBackspacePressed;

  static const double _keySize = 64;
  static const double _keyRadius = 8;
  static const double _keySpacing = 8;
  static const double _horizontalPadding = 16;
  static const double _verticalPadding = 12;

  /// Digit keys 1-9 with sublabels. Index 0 = "1" (no sublabel), 1 = "2" ("ABC"), etc.
  static const List<(String, String?)> _digitKeys = [
    ('1', null),
    ('2', 'ABC'),
    ('3', 'DEF'),
    ('4', 'GHI'),
    ('5', 'JKL'),
    ('6', 'MNO'),
    ('7', 'PQRS'),
    ('8', 'TUV'),
    ('9', 'WXYZ'),
  ];

  Color get _backgroundColor => isLight ? AppColors.light300 : AppColors.dark900;
  Color get _keyColor => isLight ? AppColors.light600 : AppColors.dark400;
  Color get _keyBorderColor => isLight ? AppColors.text200 : AppColors.dark900;
  Color get _textColor => isLight ? AppColors.text900 : AppColors.white;

  @override
  Widget build(BuildContext context) {
    final keyW = _keySize;
    final keyH = _keySize;
    final gap = _keySpacing;
    final gridWidth = 3 * keyW + 2 * gap;
    final zeroKeyWidth = 2 * keyW + gap;

    return Container(
      width: gridWidth + _horizontalPadding * 2,
      padding: const EdgeInsets.symmetric(
        horizontal: _horizontalPadding,
        vertical: _verticalPadding,
      ),
      color: _backgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDigitGrid(keyW, keyH, gap),
          SizedBox(height: gap),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildKey(keyW: zeroKeyWidth, keyH: keyH, mainLabel: '0', subLabel: null),
              SizedBox(width: gap),
              _buildIconKey(keyW: keyW, keyH: keyH, icon: Icons.backspace_outlined, onTap: onBackspacePressed),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDigitGrid(double keyW, double keyH, double gap) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var col = 0; col < 3; col++) ...[
          if (col > 0) SizedBox(width: gap),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var row = 0; row < 3; row++) ...[
                if (row > 0) SizedBox(height: gap),
                _buildKey(
                  keyW: keyW,
                  keyH: keyH,
                  mainLabel: _digitKeys[col + row * 3].$1,
                  subLabel: _digitKeys[col + row * 3].$2,
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildKey({
    required double keyW,
    required double keyH,
    required String mainLabel,
    String? subLabel,
  }) {
    return _KeyButton(
      width: keyW,
      height: keyH,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _keyRadius,
      onTap: onKeyPressed != null ? () => onKeyPressed!(mainLabel) : null,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            mainLabel,
            style: AppTextStyles.textT1SemiBold.copyWith(color: _textColor),
          ),
          if (subLabel != null) ...[
            const SizedBox(height: 2),
            Text(
              subLabel,
              style: AppTextStyles.textT5Regular.copyWith(color: _textColor),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildIconKey({
    required double keyW,
    required double keyH,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return _KeyButton(
      width: keyW,
      height: keyH,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _keyRadius,
      onTap: onTap,
      child: Icon(icon, size: 22, color: _textColor),
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({
    required this.width,
    required this.height,
    required this.backgroundColor,
    required this.borderColor,
    required this.radius,
    required this.onTap,
    required this.child,
  });

  final double width;
  final double height;
  final Color backgroundColor;
  final Color borderColor;
  final double radius;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: borderColor, width: 1),
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}
