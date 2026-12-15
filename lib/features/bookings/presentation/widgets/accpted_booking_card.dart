import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/payment/data/payment_options_model.dart';
import 'package:fixit/features/payment/presentation/bloc/bloc/payment_bloc.dart';
import 'package:fixit/features/payment/presentation/bloc/bloc/payment_event.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// An accepted booking: the provider said yes, and if they have asked for the
/// payment the card carries the one action that settles it.
class AccptedBookingCard extends StatelessWidget {
  final String bookingId;
  final String service;
  final double amount;
  final String bookingDate;
  final String partnerName;
  final VoidCallback onButtonPressed;
  final bool? isPaymentRequested;
  final PaymentOptions? razorPayOptions;
  const AccptedBookingCard({
    super.key,
    required this.service,
    required this.amount,
    required this.bookingDate,
    required this.partnerName,
    required this.onButtonPressed,
    this.isPaymentRequested,
    this.razorPayOptions,
    required this.bookingId,
  });

  @override
  Widget build(BuildContext context) {
    final bool wantsPayment = isPaymentRequested == true;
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
              const FixitStatusChip('Accepted',
                  tone: FixitStatusTone.success, dot: true),
            ],
          ),
          const SizedBox(height: FixitSpace.space3),
          const Divider(height: 1, color: FixitColors.border),
          const SizedBox(height: FixitSpace.space3),
          BookingInfoRow(
            icon: Icons.payments_outlined,
            label: 'Amount per hour',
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
          if (wantsPayment) ...[
            const SizedBox(height: FixitSpace.space3),
            FixitButton(
              'Pay now',
              icon: Icons.lock_outline_rounded,
              onPressed: () {
                BlocProvider.of<PaymentBloc>(context)
                    .add(MakePayment(razorPayOptions!, bookingId));
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// One labelled fact inside a booking card.
class BookingInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const BookingInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: FixitColors.textMuted),
        const SizedBox(width: FixitSpace.space2),
        Text(
          label,
          style: FixitType.small.copyWith(color: FixitColors.textSecondary),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: FixitType.bodyStrong.copyWith(fontSize: 13.5),
          ),
        ),
      ],
    );
  }
}
