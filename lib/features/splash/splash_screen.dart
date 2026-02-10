import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/constants/route_constants.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Splash screen — initial screen with logo, decorative fern, and role selection.
/// Features a centered logo with "Style City" text and two action buttons
/// for customer and business user types. Includes animated decorative fern with fade effect
/// and bouncing buttons.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fernController;
  late AnimationController _buttonsController;
  late Animation<double> _fernSlideAnimation;
  late Animation<double> _fernRotateAnimation;
  late Animation<double> _buttonsSlideAnimation;

  @override
  void initState() {
    super.initState();

    // Fern animation controller - 600ms
    _fernController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Fern slide animation - slides down from top while appearing
    _fernSlideAnimation = Tween<double>(begin: -150, end: 0).animate(
      CurvedAnimation(parent: _fernController, curve: Curves.easeOut),
    );

    // Fern rotation animation - rotates in while sliding
    _fernRotateAnimation = Tween<double>(begin: -0.3, end: 0).animate(
      CurvedAnimation(parent: _fernController, curve: Curves.easeOut),
    );

    // Buttons animation controller - 400ms with delay
    _buttonsController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // Buttons slide animation - bounces in from bottom
    _buttonsSlideAnimation = Tween<double>(begin: 100, end: 0).animate(
      CurvedAnimation(parent: _buttonsController, curve: Curves.elasticOut),
    );

    // Start animations in sequence
    _fernController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _buttonsController.forward();
      }
    });
  }

  @override
  void dispose() {
    _fernController.dispose();
    _buttonsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary500,
      body: SafeArea(
        child: Stack(
          children: [
            // Decorative fern in top-left with fade effect, blur, and flip with animation
            AnimatedBuilder(
              animation: Listenable.merge([_fernSlideAnimation, _fernRotateAnimation]),
              builder: (context, child) {
                return Positioned(
                  top: -80 + _fernSlideAnimation.value,
                  left: -200,
                  child: Transform.rotate(
                    angle: _fernRotateAnimation.value,
                    child: Opacity(
                      opacity: 0.15,
                      child: ImageFiltered(
                        imageFilter: ui.ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
                        child: Transform.scale(
                          scaleX: -1,
                          scaleY: 1.2,
                          child: Image.asset(
                            'assets/images/fern.png',
                            width: 400,
                            height: 550,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            // Main content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // Logo and brand name
                  Column(
                    children: [
                      // Logo image
                      Image.asset(
                        'assets/logos/logo.png',
                        width: 120,
                        height: 120,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 24),

                      // Brand name
                      Text(
                        'Style City',
                        style: AppTextStyles.headingH3SemiBold.copyWith(
                          color: AppColors.white,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(flex: 3),

                  // Action buttons with bounce animation
                  AnimatedBuilder(
                    animation: _buttonsSlideAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _buttonsSlideAnimation.value),
                        child: child,
                      );
                    },
                    child: Column(
                      children: [
                        // Customer button using AppButton
                        SizedBox(
                          width: double.infinity,
                          child: AppButton(
                            variant: AppButtonVariant.primary,
                            size: AppButtonSize.big,
                            label: 'I\'m a customer',
                            onPressed: () {
                              context.push(RouteConstants.login);
                            },
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Business button using AppButton with outline variant
                        SizedBox(
                          width: double.infinity,
                          child: AppButton(
                            variant: AppButtonVariant.outline,
                            size: AppButtonSize.big,
                            label: 'I\'m run a business',
                            onPressed: () {
                              // TODO: Navigate to business flow (not yet implemented)
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
