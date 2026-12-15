import 'package:fixit/common/widgets/state_views.dart';
import 'package:fixit/features/bookings/presentation/bloc/completed_booking_bloc/completed_bookings_bloc.dart';
import 'package:fixit/features/bookings/presentation/widgets/completed_booking_card.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CompletedBookingScreen extends StatelessWidget {
  const CompletedBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<CompletedBookingsBloc>().add(GetCompletedBookings());
    return BlocBuilder<CompletedBookingsBloc, CompletedBookingsState>(
      builder: (context, state) {
        if (state is CompletedBookingLoaded) {
          if (state.completedBooking.isEmpty) {
            return EmptyStateView(
              icon: Icons.task_alt_rounded,
              title: 'Nothing completed yet',
              message:
                  'Finished jobs appear here with the provider and what you paid.',
              actionLabel: 'Refresh',
              onAction: () => context
                  .read<CompletedBookingsBloc>()
                  .add(GetCompletedBookings()),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(
                FixitSpace.md, FixitSpace.md, FixitSpace.md, FixitSpace.lg),
            itemCount: state.completedBooking.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: FixitSpace.md),
                child: CompletedBookingCard(
                  service: state.completedBooking[index].serviceName,
                  amount: double.tryParse(
                        state.completedBooking[index].totalPayment,
                      ) ??
                      0,
                  bookingDate: state.completedBooking[index].bookingDateTime,
                  partnerName:
                      state.completedBooking[index].serviceProviderName,
                  onButtonPressed: () {},
                ),
              );
            },
          );
        }
        return const SkeletonList();
      },
    );
  }
}
