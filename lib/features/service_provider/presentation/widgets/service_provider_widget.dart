import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// One pro in a glass list: frosted monogram, name, what they do, and the way
/// to the profile.
///
/// The rating pill only appears when the data actually carries a rating; a
/// placeholder number would read as a real score.
class ServiceProviderCard extends StatelessWidget {
  final String name;
  final String profession;
  final String imageUrl;
  /// Null when the document carries no rating. The card prints nothing rather
  /// than defaulting to a number the database does not hold.
  final double? rating;
  final VoidCallback onDetailsPressed;

  const ServiceProviderCard({
    super.key,
    required this.name,
    required this.profession,
    required this.imageUrl,
    this.rating,
    required this.onDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FixitGlassCard(
      onTap: onDetailsPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              FixitFrostedMonogram(name: name, imageUrl: imageUrl, size: 50),
              const SizedBox(width: FixitSpace.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FixitType.bodyStrong.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      profession,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FixitType.small.copyWith(
                        fontSize: 13,
                        color: FixitColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (rating != null && rating! > 0) ...[
                const SizedBox(width: FixitSpace.space2),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: FixitSpace.space2,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: FixitColors.amberSoft.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(FixitRadius.pill),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 13, color: FixitColors.amber),
                      const SizedBox(width: 3),
                      Text(
                        rating!.toStringAsFixed(1),
                        style: FixitType.small.copyWith(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: FixitColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: FixitSpace.space3),
          Text(
            'View profile  →',
            style: FixitType.bodyStrong.copyWith(
              fontSize: 13,
              color: FixitColors.brand,
            ),
          ),
        ],
      ),
    );
  }
}
