import 'package:flutter/material.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Color catalog — showcases all color variables from StyleCity Figma design.
/// Displays complete color palettes: Primary, Dark, Light, Green, Yellow, Red.
class ColorCatalogScreen extends StatelessWidget {
  const ColorCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'COLORS',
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
            Text(
              'Styles',
              style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
            ),
            const SizedBox(height: 32),

            // Row 1: Primary, Dark, Light
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Primary (Sage Green)
                Expanded(
                  child: _ColorScale(
                    title: 'Primary',
                    colors: const [
                      _ColorData('100', AppColors.primary100),
                      _ColorData('200', AppColors.primary200),
                      _ColorData('300', AppColors.primary300),
                      _ColorData('400', AppColors.primary400),
                      _ColorData('500', AppColors.primary500),
                      _ColorData('600', AppColors.primary600),
                      _ColorData('700', AppColors.primary700),
                      _ColorData('800', AppColors.primary800),
                      _ColorData('900', AppColors.primary900),
                    ],
                    showHexLabels: true,
                    highlightedIndices: [0, 8], // Show hex for 100 and 900
                  ),
                ),
                const SizedBox(width: 24),

                // Featured Primary Swatches (Sage mood board)
                Container(
                  width: 200,
                  height: 360,
                  decoration: BoxDecoration(
                    color: AppColors.primary500.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 20,
                        left: 20,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.primary900,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '#182400',
                            style: AppTextStyles.textT5Regular.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 20,
                        right: 20,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.primary100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '#F5FFEB',
                            style: AppTextStyles.textT5Regular.copyWith(
                              color: AppColors.text900,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.primary300,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '#BCC8AC',
                            style: AppTextStyles.textT5Regular.copyWith(
                              color: AppColors.text900,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        right: 20,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.primary600,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '#52786D',
                            style: AppTextStyles.textT5Regular.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          'sage',
                          style: AppTextStyles.headingH2Bold.copyWith(
                            color: AppColors.white,
                            fontSize: 48,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

                // Dark
                Expanded(
                  child: _ColorScale(
                    title: 'Dark',
                    colors: const [
                      _ColorData('100', AppColors.dark100),
                      _ColorData('200', AppColors.dark200),
                      _ColorData('300', AppColors.dark300),
                      _ColorData('400', AppColors.dark400),
                      _ColorData('500', AppColors.dark500),
                      _ColorData('600', AppColors.dark600),
                      _ColorData('700', AppColors.dark700),
                      _ColorData('800', AppColors.dark800),
                      _ColorData('900', AppColors.dark900),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

                // Light
                Expanded(
                  child: _ColorScale(
                    title: 'Light',
                    colors: const [
                      _ColorData('100', AppColors.light100),
                      _ColorData('200', AppColors.light200),
                      _ColorData('300', AppColors.light300),
                      _ColorData('400', AppColors.light400),
                      _ColorData('500', AppColors.light500),
                      _ColorData('600', AppColors.light600),
                      _ColorData('700', AppColors.light700),
                      _ColorData('800', AppColors.light800),
                      _ColorData('900', AppColors.light900),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),

            // Row 2: Green, Yellow, Red
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Green
                Expanded(
                  child: _ColorScale(
                    title: 'Green',
                    colors: const [
                      _ColorData('100', AppColors.green100),
                      _ColorData('200', AppColors.green200),
                      _ColorData('300', AppColors.green300),
                      _ColorData('400', AppColors.green400),
                      _ColorData('500', AppColors.green500),
                      _ColorData('600', AppColors.green600),
                      _ColorData('700', AppColors.green700),
                      _ColorData('800', AppColors.green800),
                      _ColorData('900', AppColors.green900),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

                // Yellow
                Expanded(
                  child: _ColorScale(
                    title: 'Yellow',
                    colors: const [
                      _ColorData('100', AppColors.yellow100),
                      _ColorData('200', AppColors.yellow200),
                      _ColorData('300', AppColors.yellow300),
                      _ColorData('400', AppColors.yellow400),
                      _ColorData('500', AppColors.yellow500),
                      _ColorData('600', AppColors.yellow600),
                      _ColorData('700', AppColors.yellow700),
                      _ColorData('800', AppColors.yellow800),
                      _ColorData('900', AppColors.yellow900),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

                // Red
                Expanded(
                  child: _ColorScale(
                    title: 'Red',
                    colors: const [
                      _ColorData('100', AppColors.red100),
                      _ColorData('200', AppColors.red200),
                      _ColorData('300', AppColors.red300),
                      _ColorData('400', AppColors.red400),
                      _ColorData('500', AppColors.red500),
                      _ColorData('600', AppColors.red600),
                      _ColorData('700', AppColors.red700),
                      _ColorData('800', AppColors.red800),
                      _ColorData('900', AppColors.red900),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Color scale widget displaying a vertical stack of color swatches.
class _ColorScale extends StatelessWidget {
  const _ColorScale({
    required this.title,
    required this.colors,
    this.showHexLabels = false,
    this.highlightedIndices = const [],
  });

  final String title;
  final List<_ColorData> colors;
  final bool showHexLabels;
  final List<int> highlightedIndices;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.textT3Medium.copyWith(color: AppColors.text700),
        ),
        const SizedBox(height: 12),
        Column(
          children: colors.asMap().entries.map((entry) {
            final index = entry.key;
            final colorData = entry.value;
            final isLight = _isLightColor(colorData.color);
            final showHex = showHexLabels && highlightedIndices.contains(index);

            return Container(
              height: 40,
              decoration: BoxDecoration(
                color: colorData.color,
                border: isLight
                    ? Border.all(color: AppColors.text200.withValues(alpha: 0.2))
                    : null,
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    colorData.label,
                    style: AppTextStyles.textT4Regular.copyWith(
                      color: isLight ? AppColors.text900 : AppColors.white,
                    ),
                  ),
                  if (showHex)
                    Text(
                      _colorToHex(colorData.color),
                      style: AppTextStyles.textT5Regular.copyWith(
                        color: isLight ? AppColors.text700 : AppColors.white,
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  bool _isLightColor(Color color) {
    // Calculate relative luminance
    final r = color.red / 255.0;
    final g = color.green / 255.0;
    final b = color.blue / 255.0;
    final luminance = 0.2126 * r + 0.7152 * g + 0.0722 * b;
    return luminance > 0.5;
  }

  String _colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }
}

/// Data class for color swatch information.
class _ColorData {
  const _ColorData(this.label, this.color);

  final String label;
  final Color color;
}
