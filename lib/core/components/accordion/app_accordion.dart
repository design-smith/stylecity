import 'package:flutter/material.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Accordion panel — aligned with StyleCity Figma Accordion / Light Mode (node 56-1136).
/// Header: title + trailing chevron. Body: expandable content. Light bg, grey border, 12px radius.
class AppAccordion extends StatelessWidget {
  const AppAccordion({
    super.key,
    required this.title,
    required this.child,
    this.isExpanded = false,
    this.onExpandedChanged,
    this.leading,
  });

  final String title;
  final Widget child;
  final bool isExpanded;
  final ValueChanged<bool>? onExpandedChanged;
  final Widget? leading;

  static const double _radius = 12;
  static const double _paddingH = 16;
  static const double _paddingV = 14;
  static const double _iconSize = 24;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: AppColors.text200, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: AppColors.white,
            child: InkWell(
              onTap: onExpandedChanged != null
                  ? () => onExpandedChanged!(!isExpanded)
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: _paddingH,
                  vertical: _paddingV,
                ),
                child: Row(
                  children: [
                    if (leading != null) ...[
                      leading!,
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: Text(
                        title,
                        style: AppTextStyles.textT2SemiBold.copyWith(
                          color: AppColors.text900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      isExpanded ? Icons.expand_less : AppIcons.strokeArrowDown,
                      size: _iconSize,
                      color: AppColors.text500,
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: isExpanded
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        height: 1,
                        color: AppColors.text200,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(_paddingH),
                        child: child,
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
