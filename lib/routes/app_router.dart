import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:stylecity/core/constants/route_constants.dart';

part 'app_router.g.dart';

/// GoRouter configuration provider. All page routes removed; single placeholder.
@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: RouteConstants.home,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RouteConstants.home,
        name: 'home',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const Scaffold(
            body: Center(child: Text('StyleCity')),
          ),
        ),
      ),
      GoRoute(
        path: RouteConstants.splash,
        name: 'splash',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.login,
        name: 'login',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.loginEmail,
        name: 'login-email',
        redirect: (_, __) => RouteConstants.home,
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
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.otpVerification,
        name: 'otp-verification',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.onboarding,
        name: 'onboarding',
        redirect: (_, __) => RouteConstants.home,
      ),
      GoRoute(
        path: RouteConstants.designSystem,
        name: 'design-system',
        redirect: (_, __) => RouteConstants.home,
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
