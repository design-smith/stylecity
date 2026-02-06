import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Optional controller to inject digits from an external keypad (e.g. [AppNumericKeypad]).
class DigitCodeController {
  void Function(String digit)? _onDigit;
  VoidCallback? _onBackspace;

  /// Inject a single digit into the next empty box. Called by keypad.
  void appendDigit(String digit) => _onDigit?.call(digit);

  /// Remove the last entered digit. Called by keypad backspace.
  void backspace() => _onBackspace?.call();
}

/// Digit code input — aligned with StyleCity Figma Form - Light Mode (node 306-22).
/// Row of single-digit boxes: filled, focused (cursor), empty (dash), valid (green border), error (red border).
/// Pass [controller] when using with [AppNumericKeypad] so keypad input fills the boxes.
class AppDigitCode extends StatefulWidget {
  const AppDigitCode({
    super.key,
    this.length = 4,
    this.isError = false,
    this.isValid = false,
    this.controller,
    this.onChanged,
    this.onCompleted,
  });

  final int length;
  final bool isError;
  final bool isValid;
  final DigitCodeController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<AppDigitCode> createState() => _AppDigitCodeState();
}

class _AppDigitCodeState extends State<AppDigitCode> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  String _value = '';

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
    widget.controller?._onDigit = _injectDigit;
    widget.controller?._onBackspace = _injectBackspace;
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String text) {
    if (text.length > 1) {
      final digit = text.replaceAll(RegExp(r'\D'), '').split('').last;
      _controllers[index].text = digit;
      _controllers[index].selection = TextSelection.collapsed(offset: 1);
    }
    _notifyValue();
    if (text.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void _notifyValue() {
    final sb = StringBuffer();
    for (final c in _controllers) {
      sb.write(c.text);
    }
    _value = sb.toString();
    widget.onChanged?.call(_value);
    if (_value.length == widget.length) {
      widget.onCompleted?.call(_value);
    }
  }

  void _injectDigit(String digit) {
    final digits = digit.replaceAll(RegExp(r'\D'), '').split('');
    final d = digits.isNotEmpty ? digits.first : null;
    if (d == null) return;
    for (var i = 0; i < widget.length; i++) {
      if (_controllers[i].text.isEmpty) {
        _controllers[i].text = d;
        _controllers[i].selection = TextSelection.collapsed(offset: 1);
        _notifyValue();
        if (i < widget.length - 1) {
          _focusNodes[i + 1].requestFocus();
        }
        return;
      }
    }
  }

  void _injectBackspace() {
    for (var i = widget.length - 1; i >= 0; i--) {
      if (_controllers[i].text.isNotEmpty) {
        _controllers[i].clear();
        _notifyValue();
        _focusNodes[i].requestFocus();
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.length, (i) {
        return Padding(
          padding: EdgeInsets.only(right: i < widget.length - 1 ? 8 : 0),
          child: _DigitBox(
            controller: _controllers[i],
            focusNode: _focusNodes[i],
            isError: widget.isError,
            isValid: widget.isValid,
            onChanged: (v) => _onChanged(i, v),
          ),
        );
      }),
    );
  }
}

class _DigitBox extends StatefulWidget {
  const _DigitBox({
    required this.controller,
    required this.focusNode,
    this.isError = false,
    this.isValid = false,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isError;
  final bool isValid;
  final ValueChanged<String> onChanged;

  @override
  State<_DigitBox> createState() => _DigitBoxState();
}

class _DigitBoxState extends State<_DigitBox> {
  @override
  Widget build(BuildContext context) {
    final borderColor = widget.isError
        ? AppColors.red500
        : widget.isValid
            ? AppColors.green500
            : AppColors.text200;

    return Container(
      width: 48,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1),
      ),
      alignment: Alignment.center,
      child: TextField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          onChanged: widget.onChanged,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
          decoration: InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
            hintText: '-',
            hintStyle: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text300),
          ),
        ),
    );
  }
}
