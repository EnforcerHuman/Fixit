import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/bookings/domain/use_cases/check_distance.dart';
import 'package:fixit/features/bookings/presentation/screens/service_details.dart';
import 'package:fixit/features/bookings/presentation/widgets/location_widget.dart';
import 'package:fixit/features/service_provider/presentation/screen/current_location_providers.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

/// Where the job is: the pro's own location on the map, and a tap to set the
/// point the booking is for.
class LocationScreen extends StatelessWidget {
  final String providerId;
  final double latitude;
  final double longitude;

  const LocationScreen({
    super.key,
    required this.providerId,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    CheckDistance checkDistance = CheckDistance();

    // Use nullable variables
    double? userLatitude;
    double? userLongitude;

    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            FixitPageHeader(
              title: 'Service location',
              subtitle: 'Tap your location on the map',
              onBack: () => Navigator.of(context).maybePop(),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: FixitSpace.gutter),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(FixitRadius.lg),
                  child: LocationWidget(
                    onPositionTapped: (LatLng value) {
                      userLongitude = value.longitude;
                      userLatitude = value.latitude;
                    },
                    latitude: latitude,
                    longitude: longitude,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(FixitSpace.gutter),
              child: FixitButton(
                'Use this location',
                onPressed: () {
                  if (userLatitude == null || userLongitude == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tap your location on the map first.'),
                      ),
                    );
                    return;
                  }
                  bool isServicable = checkDistance.execute(
                      latitude, longitude, userLatitude!, userLongitude!);
                  if (isServicable) {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (ctx) => const ServiceDetailsScreen(
                              id: '',
                            )));
                  } else {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Service unavailable'),
                          content: const Text(
                              'Unfortunately, the selected provider does not service your area. Please try selecting a different provider or check back later.'),
                          actions: <Widget>[
                            TextButton(
                              child: const Text('Cancel'),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            TextButton(
                              child: const Text('See available providers'),
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (ctx) => CurrentLocationProviders(
                                        latitude: userLatitude!,
                                        longitude: userLongitude!)));
                              },
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
