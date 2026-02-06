import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stylecity/app.dart';
import 'package:stylecity/core/config/app_config.dart';

void main() {
  testWidgets('App launches and shows home page', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(
      const ProviderScope(
        child: StyleCityApp(),
      ),
    );

    // Wait for navigation and rendering
    await tester.pumpAndSettle();

    // Verify the app name is displayed
    expect(find.text(AppConfig.appName), findsWidgets);
  });
}
