import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/components/input/app_dropdown.dart';
import 'package:stylecity/core/components/input/app_input.dart';
import 'package:stylecity/core/constants/route_constants.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Customer onboarding screen
/// Collects user information step by step: address, date of birth, and gender
class CustomerOnboardingScreen extends StatefulWidget {
  const CustomerOnboardingScreen({super.key});

  @override
  State<CustomerOnboardingScreen> createState() => _CustomerOnboardingScreenState();
}

class _CustomerOnboardingScreenState extends State<CustomerOnboardingScreen> {
  final _addressController = TextEditingController();
  final _dobController = TextEditingController();
  String? _selectedGender;
  int _currentStep = 0;

  @override
  void dispose() {
    _addressController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _handleNext() {
    if (_currentStep == 0 && _addressController.text.isEmpty) {
      return;
    }
    if (_currentStep == 1 && _dobController.text.isEmpty) {
      return;
    }
    if (_currentStep == 2 && _selectedGender == null) {
      return;
    }

    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    } else {
      // All steps complete, navigate to home
      context.go(RouteConstants.home);
    }
  }

  void _handleBack() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),

                // Back button
                InkWell(
                  onTap: _handleBack,
                  child: const Icon(
                    Icons.arrow_back,
                    color: AppColors.text900,
                    size: 20,
                  ),
                ),

                const SizedBox(height: 193),

                // Step 0: Address
                if (_currentStep == 0) ...[
                  Text(
                    'What is your address',
                    style: AppTextStyles.textT1Regular.copyWith(
                      color: AppColors.text300,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AppInput(
                    controller: _addressController,
                    hintText: 'Address....',
                    prefixIcon: const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.text900,
                      size: 16,
                    ),
                  ),
                ],

                // Step 1: Date of birth
                if (_currentStep == 1) ...[
                  Text(
                    'Date of birth',
                    style: AppTextStyles.textT1Regular.copyWith(
                      color: AppColors.text300,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AppInput(
                    controller: _dobController,
                    hintText: 'dd/mm/yyyy',
                    keyboardType: TextInputType.datetime,
                    prefixIcon: const Icon(
                      Icons.calendar_today_outlined,
                      color: AppColors.text900,
                      size: 16,
                    ),
                  ),
                ],

                // Step 2: Gender
                if (_currentStep == 2) ...[
                  Text(
                    'Gender',
                    style: AppTextStyles.textT1Regular.copyWith(
                      color: AppColors.text300,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AppDropdown<String>(
                    value: _selectedGender,
                    items: const ['Male', 'Female', 'Other'],
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value;
                      });
                    },
                    hintText: 'Select gender',
                  ),
                ],

                const SizedBox(height: 150),

                // Next/Save button
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    variant: AppButtonVariant.primary,
                    size: AppButtonSize.big,
                    label: _currentStep == 2 ? 'Save' : 'Next',
                    onPressed: _handleNext,
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
