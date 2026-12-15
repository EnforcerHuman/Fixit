import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// One service in a grid: the bundled photo, the name under it.
class ServiceCard extends StatelessWidget {
  final String serviceName;
  final String imageUrl;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.serviceName,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(FixitRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => ServicePhoto(
                serviceName: serviceName,
                imageUrl: imageUrl,
                width: constraints.maxWidth,
                height: constraints.maxHeight,
              ),
            ),
          ),
          const SizedBox(height: FixitSpace.space2),
          Text(
            serviceName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: FixitType.bodyStrong.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class Service {
  final String name;
  final String image;

  Service({required this.name, required this.image});
}
