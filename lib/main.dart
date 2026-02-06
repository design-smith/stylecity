import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylecity/app.dart';
import 'package:stylecity/core/utils/logger.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Global error handling
  FlutterError.onError = (FlutterErrorDetails details) {
    Logger.error(
      'Flutter Error',
      details.exception,
      details.stack,
    );
  };

  Logger.info('Starting StyleCity application');

  runApp(
    const ProviderScope(
      child: StyleCityApp(),
    ),
  );
}
