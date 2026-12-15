import 'package:fixit/common/ui/fixit_surfaces.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The bundled artwork for each service.
///
/// One place maps a service name to a bundled asset. The app never builds these
/// URLs from Firestore: the files ship with the app, so a service tile draws
/// whether or not the network answers. When the generated images land, add the
/// file under `assets/img/services/` and one line here; nothing else changes.
///
/// The keys are normalised by [ServiceImages.assetFor], so "HVAC Services",
/// "hvac services" and "HVAC-Services" all find the same entry.
class ServiceImages {
  const ServiceImages._();

  /// The database spellings, lower-cased. One line per service: a service
  /// added later is one entry here and nothing else.
  static const Map<String, String> byName = <String, String>{
    'electrician': 'assets/services/electrician.jpg',
    'appliance service': 'assets/services/appliance-service.jpg',
    'locksmith': 'assets/services/locksmith.jpg',
    'painting': 'assets/services/painting.jpg',
    'carpenter': 'assets/services/carpenter.jpg',
    'cleaning': 'assets/services/cleaning.jpg',
    'gardener': 'assets/services/gardener.jpg',
    'pest control': 'assets/services/pest-control.jpg',
    'plumbing': 'assets/services/plumbing.jpg',
    'hvac services': 'assets/services/hvac.jpg',
    'home security': 'assets/services/home-security.jpg',
    'flooring': 'assets/services/flooring.jpg',
    'interior designing': 'assets/services/interior-designing.jpg',
    'smart home': 'assets/services/smart-home.jpg',
  };

  /// The asset for [serviceName], or null when nothing matches.
  static String? assetFor(String serviceName) {
    final String key = _normalise(serviceName);
    if (key.isEmpty) return null;
    final String? exact = byName[key];
    if (exact != null) return exact;
    // A tile named "AC repair" should still find "ac repair" when the catalogue
    // calls it "ac repair and service", and vice versa.
    for (final MapEntry<String, String> entry in byName.entries) {
      if (key.contains(entry.key) || entry.key.contains(key)) {
        return entry.value;
      }
    }
    return null;
  }

  static String _normalise(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

/// The picture for one service: the bundled artwork when the catalogue knows
/// the name, otherwise whatever the tile already had, and finally the icon
/// fallback. It never leaves a blank square.
class ServicePhoto extends StatelessWidget {
  final String serviceName;
  final String imageUrl;
  final double width;
  final double height;
  final double radius;
  final IconData fallbackIcon;

  const ServicePhoto({
    super.key,
    required this.serviceName,
    this.imageUrl = '',
    this.width = 150,
    this.height = 104,
    this.radius = FixitRadius.lg,
    this.fallbackIcon = Icons.home_repair_service_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final String? asset = ServiceImages.assetFor(serviceName);
    if (asset == null) {
      return FixitPhotoTile(
        imageUrl: imageUrl,
        fallbackIcon: fallbackIcon,
        width: width,
        height: height,
        radius: radius,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, __, ___) => FixitPhotoTile(
            imageUrl: '',
            fallbackIcon: fallbackIcon,
            width: width,
            height: height,
            radius: 0,
          ),
        ),
      ),
    );
  }
}
