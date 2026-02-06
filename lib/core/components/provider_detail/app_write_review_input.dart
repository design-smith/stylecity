import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Write review input — aligned with StyleCity Figma Provider Detail - Light Mode (node 324-4340).
/// White bg, rounded, grey border. Left: picture icon, placeholder "Leave your experience...", right: send icon. Optional attached images below.
class AppWriteReviewInput extends StatelessWidget {
  const AppWriteReviewInput({
    super.key,
    this.controller,
    this.hintText = 'Leave your experience...',
    this.attachedImages,
    this.onAttachTap,
    this.onSend,
  });

  final TextEditingController? controller;
  final String hintText;
  final List<Widget>? attachedImages;
  final VoidCallback? onAttachTap;
  final ValueChanged<String>? onSend;

  static const double _radius = 12;
  static const double _iconSize = 22;
  static const double _minHeight = 48;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: AppColors.text200, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onAttachTap,
                icon: Icon(AppIcons.strokeImage, size: _iconSize, color: AppColors.text500),
                style: IconButton.styleFrom(
                  minimumSize: const Size(44, _minHeight),
                  padding: EdgeInsets.zero,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  onSubmitted: (v) {
                    if (v.trim().isNotEmpty) onSend?.call(v.trim());
                  },
                  style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 0),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  final text = controller?.text ?? '';
                  if (text.trim().isNotEmpty) onSend?.call(text.trim());
                },
                icon: Icon(Icons.send_rounded, size: _iconSize, color: AppColors.primary500),
                style: IconButton.styleFrom(
                  minimumSize: const Size(44, _minHeight),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
          if (attachedImages != null && attachedImages!.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: attachedImages!
                    .map((w) => ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: 56,
                            height: 56,
                            child: w,
                          ),
                        ))
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
