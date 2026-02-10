import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylecity/core/constants/route_constants.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Phone verification screen where users enter the 4-digit security code
/// sent to their phone number
class PhoneVerificationScreen extends StatefulWidget {
  final String? phoneNumber;

  const PhoneVerificationScreen({
    super.key,
    this.phoneNumber,
  });

  @override
  State<PhoneVerificationScreen> createState() => _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  int _resendTimer = 40;
  Timer? _timer;
  String _code = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() {
          _resendTimer--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _onChanged(int index, String value) {
    // Only allow single digit
    if (value.length > 1) {
      _controllers[index].text = value.substring(value.length - 1);
    }

    // Auto focus next field
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }

    // Build complete code
    _code = _controllers.map((c) => c.text).join();

    // Check if complete
    if (_code.length == 4) {
      // TODO: Verify code with backend
      // Navigate to onboarding after successful verification
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          context.push(RouteConstants.onboarding);
        }
      });
      setState(() {});
    } else {
      setState(() {});
    }
  }

  void _onKeyPressed(int index, String value) {
    // Handle backspace
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _resendCode() {
    if (_resendTimer == 0) {
      setState(() {
        _resendTimer = 40;
      });
      _startTimer();
      // TODO: Implement resend code logic
    }
  }

  @override
  Widget build(BuildContext context) {
    final phoneNumber = widget.phoneNumber ?? '713-444-xxxx';
    final isComplete = _code.length == 4;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),

            // Back button
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: InkWell(
                onTap: () => context.pop(),
                child: const Icon(
                  Icons.arrow_back,
                  color: AppColors.text900,
                  size: 20,
                ),
              ),
            ),

            const SizedBox(height: 100),

            // Heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Verify phone',
                    style: AppTextStyles.headingH1Bold.copyWith(
                      color: AppColors.text900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      text: 'Please enter the 4 digit security code we just sent you at ',
                      style: AppTextStyles.textT1Regular.copyWith(
                        color: AppColors.text300,
                      ),
                      children: [
                        TextSpan(
                          text: phoneNumber,
                          style: AppTextStyles.textT1SemiBold.copyWith(
                            color: AppColors.text900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // Digit code inputs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(4, (index) {
                  return Padding(
                    padding: EdgeInsets.only(right: index < 3 ? 16 : 0),
                    child: _DigitBox(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      isSuccess: isComplete,
                      onChanged: (value) => _onChanged(index, value),
                      onKeyPressed: (value) => _onKeyPressed(index, value),
                    ),
                  );
                }),
              ),
            ),

            const Spacer(),

            // Resend timer
            Center(
              child: InkWell(
                onTap: _resendCode,
                child: Text(
                  _resendTimer > 0
                      ? 'Resend in $_resendTimer Sec'
                      : 'Resend code',
                  style: AppTextStyles.textT3Regular.copyWith(
                    color: _resendTimer > 0
                        ? AppColors.primary700
                        : AppColors.primary500,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}

/// Single digit input box matching Figma design
class _DigitBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isSuccess;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onKeyPressed;

  const _DigitBox({
    required this.controller,
    required this.focusNode,
    required this.isSuccess,
    required this.onChanged,
    required this.onKeyPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isEmpty = controller.text.isEmpty;
    final isFilled = controller.text.isNotEmpty;

    return Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        color: AppColors.light300,
        borderRadius: BorderRadius.circular(17),
        border: isSuccess && isFilled
            ? Border.all(
                color: AppColors.green500,
                width: 2,
              )
            : null,
      ),
      child: Center(
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged: (value) {
            onChanged(value);
            if (value.isEmpty) {
              onKeyPressed(value);
            }
          },
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: AppTextStyles.headingH1Bold.copyWith(
            color: AppColors.text900,
            fontSize: 34,
          ),
          decoration: InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
            hintText: isEmpty ? '-' : '',
            hintStyle: AppTextStyles.headingH1Bold.copyWith(
              color: AppColors.text300,
              fontSize: 34,
            ),
          ),
        ),
      ),
    );
  }
}
