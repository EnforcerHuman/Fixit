import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/Profile/presentation/bloc/user_details/user_details_bloc.dart';
import 'package:fixit/features/Profile/presentation/screens/profile_screen.dart';
import 'package:fixit/features/bookings/presentation/widgets/location_widget.dart';
import 'package:fixit/features/service_provider/domain/usecases/search_by_location_screen_use_cases.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

/// City: the map is the screen.
///
/// A floating card says what the map is for and carries the avatar, the map
/// fills everything under it, and the availability button sits in a bar at the
/// bottom. The behaviour is the one that was here: tap the map to pick an area,
/// then check availability for that point.
class SearchByLocationScreen extends StatefulWidget {
  const SearchByLocationScreen({super.key});

  @override
  State<SearchByLocationScreen> createState() => _SearchByLocationScreenState();
}

class _SearchByLocationScreenState extends State<SearchByLocationScreen> {
  double? _userLatitude;
  double? _userLongitude;
  String? _pickedAddress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: Stack(
        children: [
          Positioned.fill(
            child: LocationWidget(
              controlsInset: 96,
              onPositionTapped: (LatLng value) {
                setState(() {
                  _userLatitude = value.latitude;
                  _userLongitude = value.longitude;
                });
              },
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  FixitSpace.space4,
                  FixitSpace.space3,
                  FixitSpace.space4,
                  0,
                ),
                child: _CityCard(
                  address: _pickedAddress,
                  onAvatarTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  FixitSpace.space4,
                  0,
                  FixitSpace.space4,
                  FixitSpace.space3,
                ),
                child: _AvailabilityBar(
                  onPressed: () {
                    if (_userLongitude == null || _userLatitude == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pick an area on the map first'),
                        ),
                      );
                      return;
                    }
                    SearchByLocationScreenUseCases()
                        .onCheckAvailability(
                            _userLongitude!, context, _userLatitude!);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CityCard extends StatelessWidget {
  final String? address;
  final VoidCallback onAvatarTap;

  const _CityCard({required this.address, required this.onAvatarTap});

  @override
  Widget build(BuildContext context) {
    return FixitFloatingCard(
      padding: const EdgeInsets.all(FixitSpace.space3),
      child: Row(
        children: [
          const FixitIconTile.brand(
            icon: Icons.location_on_outlined,
            size: 52,
          ),
          const SizedBox(width: FixitSpace.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Pros near you',
                  style: FixitType.titleM.copyWith(fontSize: 17),
                ),
                const SizedBox(height: 2),
                Text(
                  address == null || address!.isEmpty
                      ? 'Tap the map to pick your area'
                      : address!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.small.copyWith(
                    color: FixitColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FixitSpace.space2),
          BlocBuilder<UserDetailsBloc, UserDetailsState>(
            builder: (context, state) {
              final String name =
                  state is UserDetailsLoaded ? state.user.name : '';
              if (name.trim().isEmpty) {
                return GestureDetector(
                  onTap: onAvatarTap,
                  child: Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: FixitColors.brandSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 22,
                      color: FixitColors.brand,
                    ),
                  ),
                );
              }
              return FixitAvatar(
                name: name,
                size: 44,
                onTap: onAvatarTap,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AvailabilityBar extends StatelessWidget {
  final VoidCallback onPressed;

  const _AvailabilityBar({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FixitFloatingCard(
      padding: const EdgeInsets.all(FixitSpace.space2),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: FilledButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.search_rounded, size: 20),
          label: const Text('Check availability'),
        ),
      ),
    );
  }
}
