import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Chat input — aligned with StyleCity Figma Message - Light Mode (node 56-1136).
/// Rounded input, left plus (attach), placeholder "Write a message", right send (grey inactive / teal active).
class AppChatInput extends StatefulWidget {
  const AppChatInput({
    super.key,
    this.controller,
    this.hintText = 'Write a message',
    this.onAttachTap,
    this.onSend,
  });

  final TextEditingController? controller;
  final String hintText;
  final VoidCallback? onAttachTap;
  final ValueChanged<String>? onSend;

  @override
  State<AppChatInput> createState() => _AppChatInputState();
}

class _AppChatInputState extends State<AppChatInput> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
    _hasText = _controller.text.isNotEmpty;
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.trim().isNotEmpty;
    if (hasText != _hasText) setState(() => _hasText = hasText);
  }

  static const double _radius = 24;
  static const double _iconSize = 22;
  static const double _height = 48;

  @override
  Widget build(BuildContext context) {
    final sendColor = _hasText ? AppColors.primary500 : AppColors.text400;

    return Container(
      height: _height,
      decoration: BoxDecoration(
        color: AppColors.light400,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: AppColors.text200, width: 1),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onAttachTap,
            icon: Icon(AppIcons.strokePlus, size: _iconSize, color: AppColors.text500),
            style: IconButton.styleFrom(
              minimumSize: const Size(44, _height),
              padding: EdgeInsets.zero,
            ),
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: (v) {
                if (v.trim().isNotEmpty) {
                  widget.onSend?.call(v.trim());
                  _controller.clear();
                }
              },
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 0),
              ),
            ),
          ),
          IconButton(
            onPressed: _hasText
                ? () {
                    final text = _controller.text.trim();
                    if (text.isNotEmpty) {
                      widget.onSend?.call(text);
                      _controller.clear();
                    }
                  }
                : null,
            icon: Icon(Icons.send_rounded, size: _iconSize, color: sendColor),
            style: IconButton.styleFrom(
              minimumSize: const Size(44, _height),
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
