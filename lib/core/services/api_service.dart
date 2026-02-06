import 'package:stylecity/core/config/app_config.dart';

/// API service stub for HTTP requests
/// TODO: Implement actual HTTP client with error handling
class ApiService {
  ApiService._();

  static final ApiService _instance = ApiService._();
  static ApiService get instance => _instance;

  // Base configuration
  String get baseUrl => AppConfig.baseUrl;
  Duration get timeout => AppConfig.apiTimeout;

  // HTTP Methods (stubs)
  Future<dynamic> get(String endpoint) async {
    throw UnimplementedError('API service not yet configured');
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    throw UnimplementedError('API service not yet configured');
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    throw UnimplementedError('API service not yet configured');
  }

  Future<dynamic> delete(String endpoint) async {
    throw UnimplementedError('API service not yet configured');
  }
}
