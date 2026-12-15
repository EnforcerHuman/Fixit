import 'package:fixit/features/bookings/presentation/bloc/location/location_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:fixit/features/bookings/presentation/bloc/location/location_event.dart';
import 'package:fixit/features/bookings/presentation/bloc/location/location_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationWidget extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final ValueChanged<LatLng> onPositionTapped;

  const LocationWidget({
    super.key,
    this.latitude,
    this.longitude,
    required this.onPositionTapped,
  });

  @override
  Widget build(BuildContext context) {
    // final CheckDistance _checkDistance = CheckDistance();

    return BlocBuilder<LocationBloc, LocationState>(
      builder: (context, state) {
        if (state is LocationInitial) {
          BlocProvider.of<LocationBloc>(context).add(GetLocationEvent());
          return const Center(child: Text('Getting location...'));
        } else if (state is LocationLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is LocationLoaded || state is LocationSelected) {
          LatLng position;
          if (state is LocationLoaded) {
            position = state.position;
          } else {
            position = (state as LocationSelected).selectedPosition;
          }

          return GoogleMap(
            initialCameraPosition: CameraPosition(
              target: position,
              zoom: 14,
            ),
            markers: {
              Marker(
                markerId: const MarkerId('current-location'),
                position: position,
              ),
            },
            onMapCreated: (GoogleMapController controller) {},
            onTap: (LatLng tappedPosition) async {
              // Invoke the onPositionTapped callback with the tapped position
              onPositionTapped(tappedPosition);

              // _checkDistance.execute(latitude, longitude,
              //     tappedPosition.latitude, tappedPosition.longitude);
              List<Placemark> placemarks = await placemarkFromCoordinates(
                  tappedPosition.latitude, tappedPosition.longitude);

              // Update the location with the new tapped position
              // ignore: use_build_context_synchronously
              BlocProvider.of<LocationBloc>(context).add(SelectLocationEvent(
                  tappedPosition,
                  '${placemarks.first.name},${placemarks.first.thoroughfare},${placemarks.first.locality},${placemarks.first.street},${placemarks.first.postalCode}'));
            },
          );
        } else if (state is LocationError) {
          // The raw exception used to be printed straight onto the map area
          // ("Error: Location permissions are permanently denied, we cannot
          // request permissions."), which reads like a crash. Say what happened,
          // what to do, and offer the retry.
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: FixitColors.brandSoft,
                      borderRadius: BorderRadius.circular(FixitRadius.lg),
                    ),
                    child: const Icon(Icons.location_off_rounded,
                        color: FixitColors.brand, size: 30),
                  ),
                  const SizedBox(height: 16),
                  Text('We cannot see your location',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  const Text(
                    'Allow location access for Fixit in your device settings, then try again.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 13.5, color: FixitColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () => BlocProvider.of<LocationBloc>(context)
                        .add(GetLocationEvent()),
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Try again'),
                  ),
                ],
              ),
            ),
          );
        }
        return Container();
      },
    );
  }
}
