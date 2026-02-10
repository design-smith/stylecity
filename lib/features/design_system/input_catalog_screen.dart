import 'package:flutter/material.dart';
import 'package:stylecity/core/components/input/app_input.dart';
import 'package:stylecity/core/components/input/app_phone_input.dart';
import 'package:stylecity/core/components/input/app_dropdown.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Input catalog — showcases all input field variants from StyleCity Figma design.
/// Displays text inputs, phone inputs, dropdowns, and various validation states.
class InputCatalogScreen extends StatefulWidget {
  const InputCatalogScreen({super.key});

  @override
  State<InputCatalogScreen> createState() => _InputCatalogScreenState();
}

class _InputCatalogScreenState extends State<InputCatalogScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _phoneValidController = TextEditingController(text: '7134445467');
  final TextEditingController _phoneErrorController = TextEditingController(text: '7134445467');

  String _selectedGender = 'Male';

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _phoneValidController.dispose();
    _phoneErrorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Input',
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
            // Email input with icon
            AppInput(
              controller: _emailController,
              hintText: 'Email',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            const SizedBox(height: 16),

            // Text input - Your name
            AppInput(
              controller: _nameController,
              hintText: 'Your name',
              keyboardType: TextInputType.name,
            ),
            const SizedBox(height: 16),

            // Dropdown/Select - Gender
            AppDropdown<String>(
              value: _selectedGender,
              hintText: 'Male',
              items: const ['Male', 'Female', 'Other'],
              onChanged: (value) {
                setState(() {
                  _selectedGender = value ?? 'Male';
                });
              },
            ),
            const SizedBox(height: 16),

            // Phone input - empty state
            AppPhoneInput(
              controller: _phoneController,
              hintText: 'Enter number',
              countryCode: '+84',
              onCountryTap: () {
                // Handle country selector tap
              },
            ),
            const SizedBox(height: 16),

            // Phone input - valid state (green checkmark)
            AppPhoneInput(
              controller: _phoneValidController,
              countryCode: '+84',
              isValid: true,
              onCountryTap: () {
                // Handle country selector tap
              },
            ),
            const SizedBox(height: 16),

            // Phone input - error state (red border + red X)
            AppPhoneInput(
              controller: _phoneErrorController,
              countryCode: '+84',
              isError: true,
              onCountryTap: () {
                // Handle country selector tap
              },
            ),
          ],
        ),
      ),
    );
  }
}
