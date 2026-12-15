import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The service a booking is for, and what it costs. Only the two facts the
/// record actually carries: the trade and the hourly pay.
class CustomServiceCard extends StatelessWidget {
  final String serviceType;
  final String price;

  const CustomServiceCard({
    super.key,
    required this.serviceType,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      padding: const EdgeInsets.all(FixitSpace.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const FixitIconTile.soft(icon: Icons.handyman_rounded, size: 46),
              const SizedBox(width: FixitSpace.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      serviceType,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FixitType.bodyStrong.copyWith(fontSize: 17),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: FixitSpace.space3),
          const Divider(height: 1, color: FixitColors.border),
          const SizedBox(height: FixitSpace.space3),
          Row(
            children: [
              Icon(Icons.payments_outlined,
                  size: 16, color: FixitColors.textMuted),
              const SizedBox(width: FixitSpace.space2),
              Text(
                'Price',
                style: FixitType.small.copyWith(color: FixitColors.textSecondary),
              ),
              const Spacer(),
              Text(
                price.isEmpty ? 'Not set' : '₹$price/hour',
                style: FixitType.bodyStrong.copyWith(fontSize: 13.5),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
