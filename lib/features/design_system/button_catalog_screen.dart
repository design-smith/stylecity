import 'package:flutter/material.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Button catalog — showcases all button variants from StyleCity Figma design.
/// Displays primary, primaryRed, and outline variants in all sizes with various icon configurations.
class ButtonCatalogScreen extends StatelessWidget {
  const ButtonCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Button',
          style: AppTextStyles.headingH3Bold.copyWith(color: AppColors.text900),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Primary (green/teal) buttons
            const _ButtonRow(
              label: 'Primary',
              children: [
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.small,
                  label: 'Small',
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.medium,
                  label: 'Medium',
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.big,
                  label: 'Big',
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Row 2: Primary Red buttons
            const _ButtonRow(
              children: [
                AppButton(
                  variant: AppButtonVariant.primaryRed,
                  size: AppButtonSize.small,
                  label: 'Small',
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primaryRed,
                  size: AppButtonSize.medium,
                  label: 'Medium',
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primaryRed,
                  size: AppButtonSize.big,
                  label: 'Big',
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Row 3: Primary with checkmark (leading icon)
            const _ButtonRow(
              label: 'With Leading Icon',
              children: [
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.small,
                  label: 'Small',
                  leadingIcon: Icon(AppIcons.strokeCheck),
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.medium,
                  label: 'Medium',
                  leadingIcon: Icon(AppIcons.strokeCheck),
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.big,
                  label: 'Big',
                  leadingIcon: Icon(AppIcons.strokeCheck),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Row 4: Primary with arrow (trailing icon)
            const _ButtonRow(
              label: 'With Trailing Icon',
              children: [
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.small,
                  label: 'Small',
                  trailingIcon: Icon(AppIcons.strokeChevronRight),
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.medium,
                  label: 'Medium',
                  trailingIcon: Icon(AppIcons.strokeChevronRight),
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.big,
                  label: 'Big',
                  trailingIcon: Icon(AppIcons.strokeChevronRight),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Row 5: Wide button with two labels
            const _ButtonRow(
              label: 'Wide Button',
              children: [
                AppButton(
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.big,
                  label: 'Big                    Big',
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Row 6: Outline buttons
            const _ButtonRow(
              label: 'Outline',
              children: [
                AppButton(
                  variant: AppButtonVariant.outline,
                  size: AppButtonSize.small,
                  label: 'Small',
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.outline,
                  size: AppButtonSize.medium,
                  label: 'Medium',
                ),
                SizedBox(width: 12),
                AppButton(
                  variant: AppButtonVariant.outline,
                  size: AppButtonSize.big,
                  label: 'Big',
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Row 7: Icon-only button (circular search)
            const _ButtonRow(
              label: 'Icon Only',
              children: [
                AppButton(
                  variant: AppButtonVariant.outline,
                  size: AppButtonSize.small,
                  icon: Icon(AppIcons.strokeSearch),
                  isCircular: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ButtonRow extends StatelessWidget {
  const _ButtonRow({
    this.label,
    required this.children,
  });

  final String? label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.textT3Medium.copyWith(
              color: AppColors.text500,
            ),
          ),
          const SizedBox(height: 12),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: children,
        ),
      ],
    );
  }
}
