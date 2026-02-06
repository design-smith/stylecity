/// Application configuration and environment settings
class AppConfig {
  AppConfig._();

  // App metadata
  static const String appName = 'StyleCity';
  static const String appVersion = '1.0.0';

  // API Configuration (stubs for future integration)
  static const String baseUrl = ''; // TODO: Add production API URL
  static const String apiVersion = 'v1';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Firebase Configuration (stubs for future integration)
  static const bool enableFirebase = false;

  // Maps Configuration (stubs for future integration)
  static const bool enableMaps = false;
  static const String mapsApiKey = ''; // TODO: Add Maps API key

  // Payment Configuration (stubs for future integration)
  static const bool enablePayments = false;
  static const String stripePublishableKey = ''; // TODO: Add Stripe key

  // Feature Flags
  static const bool enableNotifications = false;
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache
  static const Duration cacheExpiration = Duration(hours: 24);
}
