/// Route path constants for navigation
class RouteConstants {
  RouteConstants._();

  // Root
  static const String splash = '/splash';
  static const String home = '/';

  // Design system (component showcase)
  static const String designSystem = '/design-system';

  // Auth
  static const String login = '/login';
  static const String loginEmail = '/login/email';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String phoneVerification = '/phone-verification';
  static const String otpVerification = '/otp-verification';

  // Customer onboarding (questions flow)
  static const String onboarding = '/onboarding';

  // Discovery
  static const String discovery = '/discovery';
  static const String providerDetails = '/provider/:id';

  // Booking
  static const String booking = '/booking';
  static const String bookingDetails = '/booking/:id';
  static const String bookingConfirmation = '/booking/confirmation';

  // Wallet
  static const String wallet = '/wallet';
  static const String paymentMethods = '/wallet/payment-methods';
  static const String transactionHistory = '/wallet/transactions';

  // Profile
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String settings = '/profile/settings';

  // Notifications
  static const String notifications = '/notifications';
}
