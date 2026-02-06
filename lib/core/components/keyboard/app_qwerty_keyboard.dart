import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// QWERTY keyboard — aligned with StyleCity Figma Keyboard (node 68-1160).
/// Letter rows + shift, backspace, bottom row (123, emoji, space, Go, mic). Light/dark mode.
class AppQwertyKeyboard extends StatelessWidget {
  const AppQwertyKeyboard({
    super.key,
    this.isLight = true,
    this.onKeyPressed,
    this.onBackspacePressed,
    this.onShiftPressed,
    this.onGoPressed,
    this.on123Pressed,
    this.onEmojiPressed,
    this.onMicPressed,
  });

  final bool isLight;
  final ValueChanged<String>? onKeyPressed;
  final VoidCallback? onBackspacePressed;
  final VoidCallback? onShiftPressed;
  final VoidCallback? onGoPressed;
  final VoidCallback? on123Pressed;
  final VoidCallback? onEmojiPressed;
  final VoidCallback? onMicPressed;

  static const double _keyRadius = 6;
  static const double _keySpacing = 6;
  static const double _horizontalPadding = 8;
  static const double _verticalPadding = 8;
  static const double _letterKeyWidth = 22;
  static const double _letterKeyHeight = 40;
  static const double _specialKeyWidth = 28;
  static const double _bottomKeyHeight = 36;
  static const double _smallCircleSize = 28;

  static const String _row1 = 'QWERTYUIOP';
  static const String _row2 = 'ASDFGHJKL';
  static const String _row3 = 'ZXCVBNM';

  Color get _backgroundColor => isLight ? AppColors.light300 : AppColors.dark900;
  Color get _keyColor => isLight ? AppColors.light600 : AppColors.dark400;
  Color get _keyBorderColor => isLight ? AppColors.text200 : AppColors.dark900;
  Color get _textColor => isLight ? AppColors.text900 : AppColors.white;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: _horizontalPadding,
        vertical: _verticalPadding,
      ),
      color: _backgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLetterRow(_row1),
          const SizedBox(height: _keySpacing),
          _buildLetterRow(_row2),
          const SizedBox(height: _keySpacing),
          _buildRow3(),
          const SizedBox(height: _keySpacing),
          _buildBottomRow(),
        ],
      ),
    );
  }

  Widget _buildLetterRow(String letters) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < letters.length; i++) ...[
          if (i > 0) const SizedBox(width: _keySpacing),
          _buildLetterKey(letters[i]),
        ],
      ],
    );
  }

  Widget _buildRow3() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildIconKey(
          width: _specialKeyWidth,
          height: _letterKeyHeight,
          icon: Icons.keyboard_arrow_up,
          onTap: onShiftPressed,
        ),
        const SizedBox(width: _keySpacing),
        ..._row3Keys,
        const SizedBox(width: _keySpacing),
        _buildIconKey(
          width: _specialKeyWidth,
          height: _letterKeyHeight,
          icon: Icons.backspace_outlined,
          onTap: onBackspacePressed,
        ),
      ],
    );
  }

  List<Widget> get _row3Keys {
    final list = <Widget>[];
    for (var i = 0; i < _row3.length; i++) {
      if (i > 0) list.add(const SizedBox(width: _keySpacing));
      list.add(_buildLetterKey(_row3[i]));
    }
    return list;
  }

  Widget _buildBottomRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTextKey(width: 32, height: _bottomKeyHeight, label: '123', onTap: on123Pressed),
        const SizedBox(width: _keySpacing),
        _buildCircleKey(icon: Icons.emoji_emotions_outlined, onTap: onEmojiPressed),
        const SizedBox(width: _keySpacing),
        _buildSpaceKey(),
        const SizedBox(width: _keySpacing),
        _buildTextKey(width: 36, height: _bottomKeyHeight, label: 'Go', onTap: onGoPressed),
        const SizedBox(width: _keySpacing),
        _buildCircleKey(icon: Icons.mic_none_outlined, onTap: onMicPressed),
      ],
    );
  }

  Widget _buildLetterKey(String char) {
    return _KeyButton(
      width: _letterKeyWidth,
      height: _letterKeyHeight,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _keyRadius,
      onTap: onKeyPressed != null ? () => onKeyPressed!(char) : null,
      child: Text(
        char,
        style: AppTextStyles.textT3SemiBold.copyWith(color: _textColor),
      ),
    );
  }

  Widget _buildTextKey({
    required double width,
    required double height,
    required String label,
    VoidCallback? onTap,
  }) {
    return _KeyButton(
      width: width,
      height: height,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _keyRadius,
      onTap: onTap,
      child: Text(
        label,
        style: AppTextStyles.textT4Regular.copyWith(color: _textColor),
      ),
    );
  }

  Widget _buildIconKey({
    required double width,
    required double height,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return _KeyButton(
      width: width,
      height: height,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _keyRadius,
      onTap: onTap,
      child: Icon(icon, size: 18, color: _textColor),
    );
  }

  Widget _buildCircleKey({required IconData icon, VoidCallback? onTap}) {
    return _KeyButton(
      width: _smallCircleSize,
      height: _smallCircleSize,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _smallCircleSize / 2,
      onTap: onTap,
      child: Icon(icon, size: 18, color: _textColor),
    );
  }

  Widget _buildSpaceKey() {
    const width = 120.0;
    return _KeyButton(
      width: width,
      height: _bottomKeyHeight,
      backgroundColor: _keyColor,
      borderColor: _keyBorderColor,
      radius: _keyRadius,
      onTap: onKeyPressed != null ? () => onKeyPressed!(' ') : null,
      child: Text(
        'space',
        style: AppTextStyles.textT5Regular.copyWith(color: _textColor),
      ),
    );
  }
}

// Re-use the same _KeyButton from numeric keypad - but it's in another file. So I'll duplicate the class here or export from a shared file. For simplicity duplicate in this file.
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
