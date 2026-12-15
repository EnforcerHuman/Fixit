import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/data/datasources/auth_local%20_data_service.dart';
import 'package:fixit/features/bookings/presentation/bloc/bookig_bloc/booking_bloc.dart';
import 'package:fixit/features/bookings/presentation/screens/adress_collection_page.dart';
import 'package:fixit/features/bookings/presentation/widgets/custom_service_card.dart';
import 'package:fixit/features/service_provider/presentation/bloc/provider_details_bloc/provider_details_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final String id;
  const ServiceDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        child: BlocBuilder<ProviderDetailsBloc, ProviderDetailsState>(
          builder: (context, state) {
            if (state is! ProviderDetailsLoaded) {
              return const FixitEmptyState(
                icon: Icons.person_off_rounded,
                title: 'No provider',
                message: 'This service has no provider attached to it.',
              );
            }
            return ServiceDetailsBody(
              providerDetails: state.providerDetails,
              onBack: () => Navigator.of(context).maybePop(),
              onNext: (String details) async {
                // The booking carries the name of whoever is signed in, read
                // from the session. No literal name is written into a record.
                final BookingBloc bookingBloc = context.read<BookingBloc>();
                final String userName =
                    await AuthLocalDataService.getUserName();
                bookingBloc.add(UpdateUserName(userName));
                bookingBloc.add(UpdateWorkDetails(details));
                bookingBloc.add(
                    UpdateserviceName(state.providerDetails['serviceArea']));
                if (!context.mounted) return;
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (ctx) => const AdressCollectionPage()));
              },
            );
          },
        ),
      ),
    );
  }
}

/// The step itself, without the bloc, so the preview build can show it with a
/// real service in it.
class ServiceDetailsBody extends StatefulWidget {
  final Map<String, dynamic> providerDetails;
  final void Function(String details) onNext;
  final VoidCallback? onBack;

  const ServiceDetailsBody({
    super.key,
    required this.providerDetails,
    required this.onNext,
    this.onBack,
  });

  @override
  State<ServiceDetailsBody> createState() => _ServiceDetailsBodyState();
}

class _ServiceDetailsBodyState extends State<ServiceDetailsBody> {
  final TextEditingController _details = TextEditingController();

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FixitPageHeader(
          title: 'Selected service',
          onBack: widget.onBack,
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              FixitSpace.gutter,
              0,
              FixitSpace.gutter,
              FixitSpace.lg,
            ),
            children: [
              CustomServiceCard(
                price: widget.providerDetails['hourlyPay']?.toString() ?? '',
                serviceType: widget.providerDetails['serviceArea'] ?? '',
              ),
              const SizedBox(height: FixitSpace.lg),
              FixitField(
                controller: _details,
                label: 'Anything the pro should know?',
                hint: 'Specific instructions or details',
                maxLines: 4,
                textInputAction: TextInputAction.newline,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            FixitSpace.gutter,
            0,
            FixitSpace.gutter,
            FixitSpace.lg,
          ),
          child: FixitButton(
            'Next',
            onPressed: () => widget.onNext(_details.text),
          ),
        ),
      ],
    );
  }
}
