import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/bookings/presentation/bloc/location/location_bloc.dart';
import 'package:fixit/features/bookings/presentation/bloc/location/location_event.dart';
import 'package:fixit/features/bookings/presentation/bloc/location/location_state.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';

/// The map.
///
/// Same behaviour as before: it opens on the user at zoom 14, one marker shows
/// where they are, and a tap drops the marker on the tapped point and reverse
/// geocodes it into the bloc. Only the renderer changed: OpenStreetMap tiles
/// through flutter_map instead of Google's, with the brand dot from the design
/// in place of the default pin.
class LocationWidget extends StatefulWidget {
  final double? latitude;
  final double? longitude;
  final ValueChanged<LatLng> onPositionTapped;

  /// Room left at the bottom for whatever the screen puts over the map, so the
  /// locate control is never hidden under a bar.
  final double controlsInset;

  const LocationWidget({
    super.key,
    this.latitude,
    this.longitude,
    required this.onPositionTapped,
    this.controlsInset = FixitSpace.space4,
  });

  @override
  State<LocationWidget> createState() => _LocationWidgetState();
}

class _LocationWidgetState extends State<LocationWidget> {
  final MapController _map = MapController();
  bool _asked = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_asked) return;
    _asked = true;
    if (context.read<LocationBloc>().state is LocationInitial) {
      context.read<LocationBloc>().add(GetLocationEvent());
    }
  }

  void _recentre(LatLng point) {
    try {
      _map.move(point, 14);
    } catch (_) {
      // The map is not built yet; the initial centre already covers it.
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LocationBloc, LocationState>(
      listenWhen: (previous, current) =>
          current is LocationLoaded && previous is! LocationLoaded,
      listener: (context, state) {
        if (state is LocationLoaded) _recentre(state.position);
      },
      builder: (context, state) {
        if (state is LocationError) {
          return _LocationOff(
            onRetry: () =>
                context.read<LocationBloc>().add(GetLocationEvent()),
          );
        }

        final bool hasFix = state is LocationLoaded || state is LocationSelected;
        final LatLng? fix = state is LocationLoaded
            ? state.position
            : state is LocationSelected
                ? state.selectedPosition
                : null;

        // Before the first fix the map sits on the last known centre, or on a
        // neutral start, and says it is looking.
        final LatLng centre = fix ?? LatLng(9.9312, 76.2673);

        return Stack(
          children: [
            FlutterMap(
              mapController: _map,
              options: MapOptions(
                center: centre,
                zoom: 14,
                minZoom: 3,
                maxZoom: 18,
                onTap: (tapPosition, point) => _onTap(context, point),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.fixit',
                  maxNativeZoom: 19,
                ),
                if (fix != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: fix,
                        width: 56,
                        height: 56,
                        builder: (_) => const _BrandDot(),
                      ),
                    ],
                  ),
              ],
            ),
            if (!hasFix)
              Positioned(
                top: FixitSpace.space4,
                left: 0,
                right: 0,
                child: const Center(child: _LocatingPill()),
              ),
            Positioned(
              right: FixitSpace.space4,
              bottom: widget.controlsInset,
              child: _LocateButton(
                onTap: () {
                  context.read<LocationBloc>().add(GetLocationEvent());
                },
              ),
            ),
            Positioned(
              left: FixitSpace.space3,
              bottom: widget.controlsInset + 2,
              child: const _OsmCredit(),
            ),
          ],
        );
      },
    );
  }

  Future<void> _onTap(BuildContext context, LatLng point) async {
    widget.onPositionTapped(point);
    _recentre(point);
    final LocationBloc bloc = context.read<LocationBloc>();
    String address = '';
    try {
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        point.latitude,
        point.longitude,
      );
      if (placemarks.isNotEmpty) {
        final Placemark p = placemarks.first;
        address = [
          p.name,
          p.thoroughfare,
          p.locality,
          p.street,
          p.postalCode,
        ].where((String? part) => (part ?? '').trim().isNotEmpty).join(', ');
      }
    } catch (_) {
      // Reverse geocoding can fail with no network. The point is still a valid
      // choice, so it is selected without a street address.
      address = '';
    }
    if (!context.mounted) return;
    bloc.add(SelectLocationEvent(point, address));
  }
}

/// The marker: the brand dot, not a pin.
class _BrandDot extends StatelessWidget {
  const _BrandDot();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: FixitColors.brand.withOpacity(0.18),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: FixitColors.brand,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: FixitElevation.cards,
            ),
          ),
        ),
      ),
    );
  }
}

class _LocatingPill extends StatelessWidget {
  const _LocatingPill();

  @override
  Widget build(BuildContext context) {
    return FixitGlass(
      radius: FixitRadius.pill,
      strong: true,
      padding: const EdgeInsets.symmetric(
        horizontal: FixitSpace.space3,
        vertical: FixitSpace.space2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: FixitColors.brand,
            ),
          ),
          const SizedBox(width: FixitSpace.space2),
          Text(
            'Finding you',
            style: FixitType.small.copyWith(color: FixitColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _LocateButton extends StatelessWidget {
  final VoidCallback onTap;

  const _LocateButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FixitColors.surface,
      borderRadius: BorderRadius.circular(FixitRadius.md),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FixitRadius.md),
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(FixitRadius.md),
            border: Border.all(color: FixitColors.border),
            boxShadow: FixitElevation.floating,
          ),
          child: const Icon(
            Icons.my_location_rounded,
            size: 21,
            color: FixitColors.brand,
          ),
        ),
      ),
    );
  }
}

class _OsmCredit extends StatelessWidget {
  const _OsmCredit();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      color: Colors.white.withOpacity(0.7),
      child: const Text(
        '© OpenStreetMap',
        style: TextStyle(fontSize: 9.5, color: FixitColors.textSecondary),
      ),
    );
  }
}

/// Location off: what happened, what to do, and the retry.
class _LocationOff extends StatelessWidget {
  final VoidCallback onRetry;

  const _LocationOff({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FixitColors.canvas,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(FixitSpace.space6),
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
            child: const Icon(
              Icons.location_off_rounded,
              color: FixitColors.brand,
              size: 30,
            ),
          ),
          const SizedBox(height: FixitSpace.space4),
          Text(
            'We cannot see your location',
            textAlign: TextAlign.center,
            style: FixitType.titleM.copyWith(fontSize: 17),
          ),
          const SizedBox(height: 6),
          Text(
            'Allow location access for Fixit in your device settings, then try again. You can still tap the map to pick your area.',
            textAlign: TextAlign.center,
            style: FixitType.body.copyWith(
              fontSize: 13.5,
              color: FixitColors.textSecondary,
            ),
          ),
          const SizedBox(height: FixitSpace.space4),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}
