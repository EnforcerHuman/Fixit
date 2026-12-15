import 'package:fixit/common/widgets/state_views.dart';
import 'package:fixit/features/services/presentation/widgets/services.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the app theme uses the Fixit brand colour', () {
    final ThemeData theme = buildFixitTheme();
    expect(theme.colorScheme.primary, FixitColors.brand);
    expect(theme.scaffoldBackgroundColor, FixitColors.canvas);
  });

  testWidgets('an empty state shows its title, message and action',
      (WidgetTester tester) async {
    int taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: buildFixitTheme(),
        home: Scaffold(
          body: EmptyStateView(
            icon: Icons.event_busy_rounded,
            title: 'No requests yet',
            message: 'Nothing waiting on a provider.',
            actionLabel: 'Refresh',
            onAction: () => taps++,
          ),
        ),
      ),
    );

    expect(find.text('No requests yet'), findsOneWidget);
    expect(find.text('Nothing waiting on a provider.'), findsOneWidget);

    await tester.tap(find.text('Refresh'));
    expect(taps, 1);
  });

  testWidgets('a service card without an image shows an icon, not an error',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildFixitTheme(),
        home: Scaffold(
          body: SizedBox(
            width: 140,
            height: 140,
            child: ServiceCard(
              serviceName: 'Electrician',
              imageUrl: '',
              onTap: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Electrician'), findsOneWidget);
    expect(find.byIcon(Icons.home_repair_service_rounded), findsOneWidget);
  });
}
