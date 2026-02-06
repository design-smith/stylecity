import 'package:flutter/foundation.dart';

/// Simple logger utility for debugging
class Logger {
  Logger._();

  static void debug(String message, [dynamic data]) {
    if (kDebugMode) {
      print('🔍 DEBUG: $message${data != null ? ' | Data: $data' : ''}');
    }
  }

  static void info(String message, [dynamic data]) {
    if (kDebugMode) {
      print('ℹ️ INFO: $message${data != null ? ' | Data: $data' : ''}');
    }
  }

  static void warning(String message, [dynamic data]) {
    if (kDebugMode) {
      print('⚠️ WARNING: $message${data != null ? ' | Data: $data' : ''}');
    }
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('❌ ERROR: $message${error != null ? ' | Error: $error' : ''}');
      if (stackTrace != null) {
        print('Stack Trace: $stackTrace');
      }
    }
  }
}
