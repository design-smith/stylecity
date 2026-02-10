import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:stylecity/core/constants/route_constants.dart';
import 'package:stylecity/features/home/home_screen.dart';
import 'package:stylecity/features/splash/splash_screen.dart';
import 'package:stylecity/features/design_system/icon_catalog_screen.dart';
import 'package:stylecity/features/design_system/button_catalog_screen.dart';
import 'package:stylecity/features/design_system/input_catalog_screen.dart';
import 'package:stylecity/features/design_system/form_catalog_screen.dart';
import 'package:stylecity/features/design_system/color_catalog_screen.dart';
import 'package:stylecity/features/design_system/typography_catalog_screen.dart';
import 'package:stylecity/features/auth/customer/phone_login_screen.dart';
import 'package:stylecity/features/auth/customer/email_login_screen.dart';
import 'package:stylecity/features/auth/customer/phone_verification_screen.dart';
import 'package:stylecity/features/auth/customer/onboarding_screen.dart';

part 'app_router.g.dart';

/// GoRouter configuration provider. All page routes removed; single placeholder.
@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: RouteConstants.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RouteConstants.home,
        name: 'home',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.splash,
        name: 'splash',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.login,
        name: 'login',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const PhoneLoginScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.loginEmail,
        name: 'login-email',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const EmailLoginScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.signup,
        name: 'signup',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.forgotPassword,
        name: 'forgot-password',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.phoneVerification,
        name: 'phone-verification',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: PhoneVerificationScreen(
            phoneNumber: state.uri.queryParameters['phone'],
          ),
        ),
      ),
      GoRoute(
        path: RouteConstants.otpVerification,
        name: 'otp-verification',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.onboarding,
        name: 'onboarding',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const CustomerOnboardingScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.designSystem,
        name: 'design-system',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const IconCatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/icons',
        name: 'icons',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const IconCatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/buttons',
        name: 'buttons',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const ButtonCatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/inputs',
        name: 'inputs',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const InputCatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/forms',
        name: 'forms',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const FormCatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/colors',
        name: 'colors',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const ColorCatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/typography',
        name: 'typography',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const TypographyCatalogScreen(),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text(
          'Route not found: ${state.matchedLocation}',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
