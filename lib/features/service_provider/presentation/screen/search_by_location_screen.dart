import 'package:fixit/common/common_widgets/button.dart';
import 'package:fixit/features/bookings/presentation/widgets/location_widget.dart';
import 'package:fixit/features/service_provider/domain/usecases/search_by_location_screen_use_cases.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SearchByLocationScreen extends StatelessWidget {
  const SearchByLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double? userLatitude;
    double? userLongitude;
    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Providers near you',
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 2),
                  Text('Tap the map to pick the area you need',
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(color: Color(0xFFF1F5F9)),
              child: LocationWidget(
                onPositionTapped: (LatLng value) {
                  userLongitude = value.longitude;
                  userLatitude = value.latitude;
                },
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: RoundButton(
                title: 'Check Availability',
                onPressed: () {
                  if (userLongitude == null || userLatitude == null) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Pick an area on the map first')));
                  } else {
                    SearchByLocationScreenUseCases
                        searchByLocationScreenUseCases =
                        SearchByLocationScreenUseCases();
                    searchByLocationScreenUseCases.onCheckAvailability(
                        userLongitude!, context, userLatitude!);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
