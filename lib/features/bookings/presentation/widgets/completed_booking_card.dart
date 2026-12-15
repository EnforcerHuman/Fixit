import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/bookings/presentation/widgets/accpted_booking_card.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// A finished job: the same facts as an accepted booking, with the total paid
/// and no action left to take.
class CompletedBookingCard extends StatelessWidget {
  final String service;
  final double amount;
  final String bookingDate;
  final String partnerName;
  final VoidCallback onButtonPressed;
  const CompletedBookingCard({
    super.key,
    required this.service,
    required this.amount,
    required this.bookingDate,
    required this.partnerName,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      padding: const EdgeInsets.all(FixitSpace.space3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const FixitIconTile.soft(icon: Icons.handyman_rounded, size: 42),
              const SizedBox(width: FixitSpace.space3),
              Expanded(
                child: Text(
                  service,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.bodyStrong.copyWith(fontSize: 15.5),
                ),
              ),
              const FixitStatusChip('Completed',
                  tone: FixitStatusTone.brand, dot: true),
            ],
          ),
          const SizedBox(height: FixitSpace.space3),
          const Divider(height: 1, color: FixitColors.border),
          const SizedBox(height: FixitSpace.space3),
          BookingInfoRow(
            icon: Icons.receipt_long_outlined,
            label: 'Total amount',
            value: '₹${amount.toStringAsFixed(2)}',
          ),
          const SizedBox(height: FixitSpace.space2),
          BookingInfoRow(
            icon: Icons.event_outlined,
            label: 'Booking date',
            value: bookingDate,
          ),
          const SizedBox(height: FixitSpace.space2),
          BookingInfoRow(
            icon: Icons.person_outline_rounded,
            label: 'Provider name',
            value: partnerName,
          ),
        ],
      ),
    );
  }
}
