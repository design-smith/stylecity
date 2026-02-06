import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylecity/core/config/app_config.dart';
import 'package:stylecity/core/theme/app_theme.dart';
import 'package:stylecity/routes/app_router.dart';

/// Root application widget with Riverpod and GoRouter integration
class StyleCityApp extends ConsumerWidget {
  const StyleCityApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,

      // Theme configuration
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.system,

      // Router configuration
      routerConfig: router,
    );
  }
}
