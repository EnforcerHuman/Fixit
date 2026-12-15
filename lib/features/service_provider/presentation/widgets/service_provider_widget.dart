import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ServiceProviderCard extends StatelessWidget {
  final String name;
  final String profession;
  final String imageUrl;
  final double rating;
  final VoidCallback onDetailsPressed;

  const ServiceProviderCard({
    super.key,
    required this.name,
    required this.profession,
    required this.imageUrl,
    required this.rating,
    required this.onDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172,
      decoration: BoxDecoration(
        color: FixitColors.surface,
        borderRadius: BorderRadius.circular(FixitRadius.lg),
        border: Border.all(color: FixitColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 96,
            width: double.infinity,
            child: imageUrl.trim().isEmpty
                ? _fallback()
                : Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _fallback(),
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(color: FixitColors.brandSoft);
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.trim().isEmpty ? 'Service provider' : name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: FixitColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  profession.trim().isEmpty ? 'General service' : profession,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: FixitColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 15, color: Color(0xFFF5A524)),
                    const SizedBox(width: 3),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: FixitColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 30,
                      child: FilledButton(
                        onPressed: onDetailsPressed,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 30),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(FixitRadius.pill),
                          ),
                          textStyle: const TextStyle(
                              fontSize: 11.5, fontWeight: FontWeight.w600),
                        ),
                        child: const Text('Details'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fallback() {
    return Container(
      color: FixitColors.brandSoft,
      alignment: Alignment.center,
      child: const Icon(Icons.person_rounded,
          size: 34, color: FixitColors.brand),
    );
  }
}
