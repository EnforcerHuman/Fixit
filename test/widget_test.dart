import 'package:fixit/common/ui/fixit_service_photo.dart';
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

  test('the artwork map knows the catalogue names and leaves the rest alone', () {
    expect(ServiceImages.assetFor('Electrician'), 'assets/services/electrician.jpg');
    expect(ServiceImages.assetFor('HVAC Services'), 'assets/services/hvac.jpg');
    expect(ServiceImages.assetFor('Window glazing'), isNull);
    expect(ServiceImages.assetFor(''), isNull);
  });

  testWidgets(
      'a service card for a name the artwork does not know falls back to the icon',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildFixitTheme(),
        home: Scaffold(
          body: SizedBox(
            width: 140,
            height: 200,
            child: ServiceCard(
              serviceName: 'Window glazing',
              imageUrl: '',
              onTap: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Window glazing'), findsOneWidget);
    expect(find.byIcon(Icons.home_repair_service_rounded), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'a service card for a known name draws the bundled artwork, not an error',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildFixitTheme(),
        home: Scaffold(
          body: SizedBox(
            width: 140,
            height: 200,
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
    final Image photo = tester.widget<Image>(find.byType(Image));
    expect((photo.image as AssetImage).assetName, 'assets/services/electrician.jpg');
    expect(photo.errorBuilder, isNotNull);
    expect(find.byIcon(Icons.home_repair_service_rounded), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
