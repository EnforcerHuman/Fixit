import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final String serviceName;
  final String imageUrl;
  final VoidCallback onTap;
  const ServiceCard(
      {super.key,
      required this.serviceName,
      required this.imageUrl,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FixitColors.surface,
      borderRadius: BorderRadius.circular(FixitRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FixitRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(FixitRadius.lg),
            border: Border.all(color: FixitColors.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 56,
                height: 56,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(FixitRadius.md),
                  child: imageUrl.trim().isEmpty
                      ? _fallback()
                      : Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _fallback(),
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return const _Skeleton();
                          },
                        ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                serviceName,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: FixitColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fallback() {
    return Container(
      color: FixitColors.brandSoft,
      alignment: Alignment.center,
      child: const Icon(Icons.home_repair_service_rounded,
          size: 24, color: FixitColors.brand),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return Container(color: FixitColors.brandSoft);
  }
}

class Service {
  final String name;
  final String image;

  Service({required this.name, required this.image});
}
