import 'package:flutter/material.dart';
import 'package:stylecity/core/components/form/app_slider.dart';
import 'package:stylecity/core/components/form/app_tag.dart';
import 'package:stylecity/core/components/form/app_checkbox.dart';
import 'package:stylecity/core/components/form/app_switch.dart';
import 'package:stylecity/core/components/form/app_digit_code.dart';
import 'package:stylecity/core/components/form/app_map_pin.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Form catalog — showcases all form elements from StyleCity Figma design.
/// Displays sliders, tags, checkboxes, map pins, digit codes, and switches.
class FormCatalogScreen extends StatefulWidget {
  const FormCatalogScreen({super.key});

  @override
  State<FormCatalogScreen> createState() => _FormCatalogScreenState();
}

class _FormCatalogScreenState extends State<FormCatalogScreen> {
  double _sliderValue = 50;
  RangeValues _rangeValues = const RangeValues(30, 70);
  bool _checkbox1 = false;
  bool _checkbox2 = true;
  bool _switchValue = true;
  int? _selectedPin;
  String _digitCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Form',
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
            // Slider Section
            _SectionHeader(title: 'Slider'),
            const SizedBox(height: 16),
            
            // Single Slider
            _SubHeader(title: 'Single'),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(8),
              ),
              child: AppSlider(
                value: _sliderValue,
                onChanged: (value) {
                  setState(() => _sliderValue = value);
                },
              ),
            ),
            const SizedBox(height: 24),

            // Range Slider
            _SubHeader(title: 'Range'),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(8),
              ),
              child: AppRangeSlider(
                values: _rangeValues,
                onChanged: (values) {
                  setState(() => _rangeValues = values);
                },
              ),
            ),
            const SizedBox(height: 32),

            // Tag Section
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionHeader(title: 'Tag'),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            AppTag(
                              label: 'Haircuts',
                              selected: true,
                              onTap: () {},
                              onRemove: () {},
                            ),
                            AppTag(
                              label: 'Hair coloring',
                              selected: false,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Checkbox Section
            _SectionHeader(title: 'Checkbox'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      AppCheckbox(
                        value: _checkbox1,
                        onChanged: (value) {
                          setState(() => _checkbox1 = value ?? false);
                        },
                      ),
                      const SizedBox(width: 12),
                      AppCheckbox(
                        value: _checkbox2,
                        onChanged: (value) {
                          setState(() => _checkbox2 = value ?? false);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Map-pin and Digit code row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Map-pin Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionHeader(title: 'Map-pin'),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: AppMapPinSelector(
                          selectedIndex: _selectedPin,
                          onPinSelected: (index) {
                            setState(() => _selectedPin = index);
                          },
                          pins: const [
                            MapPinData(icon: Icons.location_on),
                            MapPinData(icon: Icons.location_on),
                            MapPinData(icon: Icons.location_on, isCheckered: true),
                            MapPinData(icon: Icons.location_on, isCheckered: true),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

                // Digit code Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionHeader(title: 'Digit code'),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            // Empty state with dashes
                            AppDigitCode(
                              length: 3,
                              onChanged: (code) {
                                setState(() => _digitCode = code);
                              },
                            ),
                            const SizedBox(height: 16),
                            // Valid state (green border)
                            AppDigitCode(
                              length: 2,
                              isValid: true,
                              onChanged: (code) {},
                            ),
                            const SizedBox(height: 16),
                            // Error state (red border)
                            AppDigitCode(
                              length: 2,
                              isError: true,
                              onChanged: (code) {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Switch Section
            _SectionHeader(title: 'Switch'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.text200, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  AppSwitch(
                    value: !_switchValue,
                    onChanged: (value) {
                      setState(() => _switchValue = !value);
                    },
                  ),
                  const SizedBox(width: 16),
                  AppSwitch(
                    value: _switchValue,
                    onChanged: (value) {
                      setState(() => _switchValue = value);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.headingH5SemiBold.copyWith(color: AppColors.text900),
    );
  }
}

class _SubHeader extends StatelessWidget {
  const _SubHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.textT3Medium.copyWith(color: AppColors.text700),
    );
  }
}
