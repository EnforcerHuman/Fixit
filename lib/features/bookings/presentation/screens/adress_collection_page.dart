// ignore_for_file: use_build_context_synchronously

import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/data/datasources/auth_local%20_data_service.dart';
import 'package:fixit/features/bookings/data/model/adress_model.dart';
import 'package:fixit/features/bookings/presentation/bloc/bookig_bloc/booking_bloc.dart';
import 'package:fixit/features/bookings/presentation/widgets/custom_calender.dart';
import 'package:fixit/features/bookings/presentation/widgets/time_slots.dart';
import 'package:fixit/features/main_navigation/presentation/screens/main_screen.dart';
import 'package:fixit/features/service_provider/presentation/bloc/provider_details_bloc/provider_details_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class AdressCollectionPage extends StatefulWidget {
  const AdressCollectionPage({super.key});

  @override
  State<AdressCollectionPage> createState() => _AdressCollectionPageState();
}

class _AdressCollectionPageState extends State<AdressCollectionPage> {
  final TextEditingController houseNumberController = TextEditingController();
  final TextEditingController streetNumberController = TextEditingController();
  final TextEditingController complteAdressController = TextEditingController();

  /// The day the job is for. Defaults to today and cannot go earlier.
  late DateTime bookingDate = _today();
  String? selectedSlot;

  static DateTime _today() {
    final DateTime now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void dispose() {
    houseNumberController.dispose();
    streetNumberController.dispose();
    complteAdressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        child: BlocConsumer<BookingBloc, BookingState>(
          listener: (context, state) {
            if (state is BookingDataSubmited) {
              _showSubmissionDialog(context);
            }
          },
          builder: (context, state) {
            return BlocBuilder<ProviderDetailsBloc, ProviderDetailsState>(
              builder: (context, detailsState) {
                final Map<String, dynamic> details =
                    detailsState is ProviderDetailsLoaded
                        ? detailsState.providerDetails
                        : const <String, dynamic>{};
                final List<String> slots = TimeSlotOptions.fromWorkingHours(
                  details['workingFrom']?.toString(),
                  details['workingTo']?.toString(),
                );
                final bool canSubmit = selectedSlot != null;

                return Column(
                  children: [
                    FixitPageHeader(
                      title: 'Your address',
                      subtitle: 'Where and when should the pro come?',
                      onBack: () => Navigator.of(context).maybePop(),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          FixitSpace.gutter,
                          0,
                          FixitSpace.gutter,
                          FixitSpace.lg + 120,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FixitField(
                              controller: houseNumberController,
                              label: 'House number',
                              hint: 'e.g. 12A',
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            FixitField(
                              controller: streetNumberController,
                              label: 'Street',
                              hint: 'e.g. MG Road',
                            ),
                            const SizedBox(height: FixitSpace.space4),
                            FixitField(
                              controller: complteAdressController,
                              label: 'Full address',
                              hint: 'Area, landmark, city',
                              maxLines: 3,
                              textInputAction: TextInputAction.newline,
                            ),
                            const SizedBox(height: FixitSpace.space5),
                            Text('Day', style: FixitType.bodyStrong),
                            const SizedBox(height: FixitSpace.space2),
                            SizedBox(
                              height: 320,
                              child: CustomCalendar(
                                minDate: _today(),
                                onDateChanged:
                                    (DateRangePickerSelectionChangedArgs args) {
                                  if (args.value is DateTime) {
                                    setState(() {
                                      bookingDate = args.value as DateTime;
                                    });
                                  }
                                },
                              ),
                            ),
                            const SizedBox(height: FixitSpace.space5),
                            Row(
                              children: [
                                Text('Time', style: FixitType.bodyStrong),
                                const SizedBox(width: FixitSpace.space2),
                                Expanded(
                                  child: Text(
                                    slots.isEmpty
                                        ? ''
                                        : 'the pro works ${TimeSlotOptions.describeWindow(details['workingFrom']?.toString(), details['workingTo']?.toString())}',
                                    style: FixitType.small.copyWith(
                                      fontSize: 12.5,
                                      color: FixitColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: FixitSpace.space3),
                            TimeSlotPicker(
                              slots: slots,
                              selected: selectedSlot,
                              onSelected: (String slot) =>
                                  setState(() => selectedSlot = slot),
                            ),
                            const SizedBox(height: FixitSpace.space2),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        FixitSpace.gutter,
                        0,
                        FixitSpace.gutter,
                        FixitSpace.lg,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!canSubmit)
                            Padding(
                              padding: const EdgeInsets.only(
                                  bottom: FixitSpace.space2),
                              child: Text(
                                'Choose a time to continue.',
                                style: FixitType.small.copyWith(
                                  fontSize: 12.5,
                                  color: FixitColors.textSecondary,
                                ),
                              ),
                            ),
                          FixitButton(
                            'Submit request',
                            onPressed: canSubmit
                                ? () async {
                                    AddressModel adress = AddressModel(
                                        completeAddress:
                                            complteAdressController.text,
                                        houseNumber:
                                            houseNumberController.text,
                                        streetNumber:
                                            streetNumberController.text);
                                    String username =
                                        await AuthLocalDataService.getUserName();
                                    if (!mounted) return;
                                    context
                                        .read<BookingBloc>()
                                        .add(UpdateUserName(username));
                                    context
                                        .read<BookingBloc>()
                                        .add(UpdateAdress(adress));
                                    context.read<BookingBloc>().add(
                                        UpdateBookingDateTime(
                                            DateFormat('yyyy-MM-dd')
                                                .format(bookingDate)));
                                    context
                                        .read<BookingBloc>()
                                        .add(UpdateTimeSlot(selectedSlot!));
                                    context
                                        .read<BookingBloc>()
                                        .add(SubmitBookingData());
                                  }
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

void _showSubmissionDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Request sent'),
        content: const Text(
          'Your request is with the service provider. We will update you as soon as they answer.',
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('OK'),
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (ctx) => const MainScreen()),
                (route) => false,
              );
            },
          ),
        ],
      );
    },
  );
}
