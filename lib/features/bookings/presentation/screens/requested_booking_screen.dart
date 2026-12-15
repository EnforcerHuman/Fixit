import 'package:fixit/common/widgets/state_views.dart';
import 'package:fixit/features/bookings/presentation/bloc/requested_bookings_bloc/requested_bookings_bloc.dart';
import 'package:fixit/features/bookings/presentation/widgets/booking_card.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RequestedBookingScreen extends StatelessWidget {
  const RequestedBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<RequestedBookingsBloc>().add(GetRequestedBooking());
    return BlocBuilder<RequestedBookingsBloc, RequestedBookingsState>(
      builder: (context, state) {
        if (state is RequestedBookingLoaded) {
          if (state.requestedBooking.isEmpty) {
            return EmptyStateView(
              icon: Icons.pending_actions_rounded,
              title: 'No requests yet',
              message:
                  'When you book a service, the request shows up here while you wait for the provider to accept.',
              actionLabel: 'Refresh',
              onAction: () => context
                  .read<RequestedBookingsBloc>()
                  .add(GetRequestedBooking()),
            );
          }
          return _buildBookings(state);
        } else if (state is RequestedBookingError) {
          return ErrorStateView(
            message: state.errorMessage,
            onRetry: () => context
                .read<RequestedBookingsBloc>()
                .add(GetRequestedBooking()),
          );
        }
        return const SkeletonList();
      },
    );
  }
}

Widget _buildBookings(RequestedBookingLoaded state) {
  return ListView.builder(
    padding: const EdgeInsets.fromLTRB(
        FixitSpace.md, FixitSpace.md, FixitSpace.md, FixitSpace.lg),
    itemCount: state.requestedBooking.length,
    itemBuilder: (context, index) {
      final booking = state.requestedBooking[index];
      double hourlyPayment = double.tryParse(booking.hourlyPayment) ?? 99;
      return Padding(
        padding: const EdgeInsets.only(bottom: FixitSpace.md),
        child: BookingCard(
          onButtonPressed: () {},
          service: booking.serviceName,
          amount: hourlyPayment,
          bookingDate: booking.bookingDateTime,
          partnerName: booking.serviceProviderName,
        ),
      );
    },
  );
}

void onButtonPressed() {}

void showWaarning(BuildContext context, Function() onpressed) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure?'),
          content: const Text('Do you want to cancel the booking request'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Keep it'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop();
                onpressed();
              },
              child: const Text('Cancel request'),
            ),
          ],
        );
      });
}
