import 'package:fixit/features/Profile/data/user_datasource.dart';
import 'package:fixit/features/Profile/domain/usecases/user_details.dart';
import 'package:fixit/features/Profile/presentation/bloc/user_details/user_details_bloc.dart';
import 'package:fixit/features/authentication/data/datasources/firebase_phone_auth_services.dart';
import 'system_screen.dart';
import 'package:fixit/features/authentication/presentation/bloc/User/user_bloc.dart';
import 'package:fixit/features/authentication/presentation/bloc/forgot_password/forgot_password_bloc.dart';
import 'package:fixit/features/authentication/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:fixit/features/authentication/presentation/bloc/sign_up_bloc/sign_up_bloc.dart';
import 'package:fixit/features/bookings/data/data_source/booking_remote_data_source.dart';
import 'package:fixit/features/bookings/data/data_source/get_location.dart';
import 'package:fixit/features/bookings/domain/use_cases/booking_use_case.dart';
import 'package:fixit/features/bookings/presentation/bloc/accepted_bookings_bloc/accepted_bookings_bloc.dart';
import 'package:fixit/features/bookings/presentation/bloc/bookig_bloc/booking_bloc.dart';
import 'package:fixit/features/bookings/presentation/bloc/completed_booking_bloc/completed_bookings_bloc.dart';
import 'package:fixit/features/bookings/presentation/bloc/location/location_bloc.dart';
import 'package:fixit/features/bookings/presentation/bloc/requested_bookings_bloc/requested_bookings_bloc.dart';
import 'package:fixit/features/bookings/presentation/bloc/top_nav_bar_bloc/top_nav_bar_bloc.dart';
import 'package:fixit/features/chat/data/data_source/firebase_chat_data_source.dart';
import 'package:fixit/features/chat/presentation/bloc/chat_bloc/chat_bloc.dart';
import 'package:fixit/features/chat/presentation/bloc/conversation_bloc/conversation_bloc.dart';
import 'package:fixit/features/main_navigation/presentation/bloc/bottom_navigation_bloc/bottom_navigation_bloc_bloc.dart';
import 'package:fixit/features/payment/data/razor_pay_remote_data_source.dart';
import 'package:fixit/features/payment/presentation/bloc/bloc/payment_bloc.dart';
import 'package:fixit/features/service_provider/data/data_sources/service_provider_data_source.dart';
import 'package:fixit/features/service_provider/data/data_sources/service_provider_search.dart';
import 'package:fixit/features/service_provider/domain/usecases/filter_provider_by_area.dart';
import 'package:fixit/features/service_provider/presentation/bloc/bloc/provider_stats_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/profession_specific_bloc/profession_specific_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/providers_by_location/providers_by_location_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/search_bloc/service_provider_search_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/service_provider_bloc/service_provider_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/provider_details_bloc/provider_details_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/service_provider_sorting_bloc/service_provider_sorting_bloc.dart';
import 'package:fixit/features/services/data/data_sources/service_remote_repository.dart';
import 'package:fixit/features/services/presentation/bloc/service_search_bloc/service_search_bloc.dart';
import 'package:fixit/features/services/presentation/bloc/services_bloc/services_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:fixit/common/onboarding/onboarding.dart';
import 'package:fixit/features/bookings/presentation/screens/all_bookings_screen.dart';
import 'package:fixit/features/bookings/presentation/screens/adress_collection_page.dart';
import 'package:fixit/features/bookings/presentation/screens/location_screen.dart';
import 'package:fixit/features/bookings/presentation/screens/service_details.dart';
import 'package:fixit/features/bookings/presentation/widgets/booking_card.dart';
import 'package:fixit/features/bookings/presentation/widgets/accpted_booking_card.dart';
import 'package:fixit/features/bookings/presentation/widgets/completed_booking_card.dart';
import 'package:fixit/features/chat/presentation/pages/conversation_list_screen.dart';
import 'package:fixit/features/Profile/presentation/screens/profile_screen.dart';
import 'package:fixit/features/main_navigation/presentation/screens/main_screen.dart';
import 'package:fixit/features/service_provider/presentation/screen/search_by_location_screen.dart';
import 'package:fixit/features/service_provider/presentation/screen/service_provider_details_screen.dart';
import 'package:fixit/features/service_provider/presentation/screen/service_provider_listing_screen.dart';
import 'package:fixit/features/services/presentation/screens/service_listing_screen.dart';
import 'dart:convert';

import 'package:fixit/theme/app_theme.dart';

/// Preview entrypoint for screenshots of screens that normally sit behind the
/// login flow. Same blocs as the real app, starting at the tabbed main screen.
/// Not part of the app build: `flutter build web -t tool/preview/main.dart`.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBIL2QGPyrbqyCXF9sCP_m0lrhvr6gK2oM",
      appId: "1:697886710494:android:773bddd5f8e39041c3004f",
      messagingSenderId: "697886710494",
      projectId: "fixit-1b8b8",
      storageBucket: "fixit-1b8b8.appspot.com",
    ),
  );
  runApp(const PreviewApp());
}

Widget _screenFor(String? screen) {
  switch (screen) {
    case 'system':
      return const DesignSystemScreen();
    case 'listing':
      return const ServiceListingScreen();
    case 'dump-detail':
      return const Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: _DetailDump()),
      );
    case 'dump':
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
            builder: (context, state) {
              if (state is ServiceProviderLoaded && state.providers.isNotEmpty) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    const JsonEncoder.withIndent('  ')
                        .convert(state.providers.first),
                    style: const TextStyle(fontSize: 11, color: Colors.black),
                  ),
                );
              }
              return const Center(child: Text('loading'));
            },
          ),
        ),
      );
    case 'service-details':
      return Scaffold(
        backgroundColor: FixitColors.canvas,
        body: ServiceDetailsBody(
          providerDetails: const <String, dynamic>{
            'serviceArea': 'Plumbing',
            'hourlyPay': 450,
          },
          onNext: (_) {},
          onBack: () {},
        ),
      );
    case 'address':
      return const _AddressPreview();
    case 'location':
      return const LocationScreen(
        providerId: 'preview',
        latitude: 9.9816,
        longitude: 76.2999,
      );
    case 'booking-card':
      return Scaffold(
        backgroundColor: FixitColors.canvas,
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              BookingCard(
                service: 'AC service and gas top-up',
                amount: 450,
                bookingDate: 'Tomorrow, 10:00 AM',
                partnerName: 'Sreejith K',
                onButtonPressed: () {},
              ),
              const SizedBox(height: 12),
              ConversationRow(
                providerName: 'Sreejith K',
                lastMessage: 'I can be there by ten.',
                time: '9:41 AM',
                onTap: () {},
              ),
            ],
          ),
        ),
      );
    case 'booking-accepted':
      return Scaffold(
        backgroundColor: FixitColors.canvas,
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              AccptedBookingCard(
                bookingId: 'preview',
                service: 'AC service and gas top-up',
                amount: 450,
                bookingDate: 'Tomorrow, 10:00 AM',
                partnerName: 'Sreejith K',
                isPaymentRequested: true,
                razorPayOptions: null,
                onButtonPressed: () {},
              ),
              const SizedBox(height: 12),
              AccptedBookingCard(
                bookingId: 'preview',
                service: 'Deep clean, two bedrooms',
                amount: 300,
                bookingDate: 'Sat, 4:30 PM',
                partnerName: 'Anitha M',
                isPaymentRequested: false,
                onButtonPressed: () {},
              ),
              const SizedBox(height: 12),
              CompletedBookingCard(
                service: 'Tap and pipe repair',
                amount: 750,
                bookingDate: '12 Dec, 9:00 AM',
                partnerName: 'Stephen T',
                onButtonPressed: () {},
              ),
            ],
          ),
        ),
      );
    case 'bookings':
      return AllBookingsScreen();
    case 'messages':
      return const ConversationListScreen();
    case 'providers':
      return const ServiceProviderListingScreen();
    case 'detail-missing':
      // A real screen, a real failed read: the error branch with its retry.
      return const ServiceProviderDetailsScreen(id: 'not-a-real-provider');
    case 'detail-empty':
      // A pro with no bio and no completed jobs: the two states the real data
      // will hit, drawn by the same widgets the screen uses.
      return Scaffold(
        backgroundColor: FixitColors.canvas,
        body: ProviderDetailBody(
        providerDetails: const <String, dynamic>{
          'name': 'Anand R',
          'serviceArea': 'Plumbing',
          'profileImage': '',
          'info': '',
          'experience': '3 years',
        },
        completedCount: 0,
        onBook: () {},
        ),
      );
    case 'detail-loading':
      return const ProviderDetailLoadingState();
    case 'detail-error':
      return ProviderDetailErrorState(onBack: () {});
    case 'profile':
      return const ProfileScreen();
    case 'city':
      return const SearchByLocationScreen();
    case 'onboarding':
      return OnBoardingScreen(
        initialPage: int.tryParse(Uri.base.queryParameters['page'] ?? '1') == null
            ? 0
            : int.parse(Uri.base.queryParameters['page']!) - 1,
      );
    default:
      return const MainScreen();
  }
}

class _DetailDump extends StatefulWidget {
  const _DetailDump();

  @override
  State<_DetailDump> createState() => _DetailDumpState();
}

class _DetailDumpState extends State<_DetailDump> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<ProviderDetailsBloc>()
          .add(GetProviderDetails('KzAZTA9vKPYKeE0cqu6BDunGlwz1'));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProviderDetailsBloc, ProviderDetailsState>(
      builder: (context, state) {
        if (state is ProviderDetailsLoaded) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(10),
            child: Text(
              const JsonEncoder.withIndent('  ').convert(state.providerDetails),
              style: const TextStyle(fontSize: 11, color: Colors.black),
            ),
          );
        }
        return Center(child: Text(state.runtimeType.toString()));
      },
    );
  }
}

/// The address step with a real provider loaded, so the time slots come from
/// that provider's own working hours rather than from a fixture.
class _AddressPreview extends StatefulWidget {
  const _AddressPreview();

  @override
  State<_AddressPreview> createState() => _AddressPreviewState();
}

class _AddressPreviewState extends State<_AddressPreview> {
  bool _requested = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load(null));
  }

  void _load(ServiceProviderState? state) {
    if (_requested) return;
    final ServiceProviderState current =
        state ?? context.read<ServiceProviderBloc>().state;
    if (current is ServiceProviderLoaded && current.providers.isNotEmpty) {
      _requested = true;
      context
          .read<ProviderDetailsBloc>()
          .add(GetProviderDetails(current.providers.first['id']));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ServiceProviderBloc, ServiceProviderState>(
      listenWhen: (_, state) => state is ServiceProviderLoaded,
      listener: (context, state) => _load(state),
      child: const AdressCollectionPage(),
    );
  }
}

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
    providers: [
      BlocProvider(create: (context) => SignUpBloc()),
      BlocProvider(create: (context) => UserBloc()),
      BlocProvider(create: (context) => SignInBloc()),
      BlocProvider(
          create: (context) => ForgotPasswordBloc(PhoneAuthentication())),
      BlocProvider(create: (context) => MainNavigationBloc()),
      BlocProvider(
          create: (context) =>
              ServiceProviderBloc(ServiceProviderDataSource())
                ..add(GetServiceProvider())),
      BlocProvider(
          create: (context) =>
              ServicesBloc(ServiceRemoteRepository())..add(GetServices())),
      BlocProvider(
          create: (context) =>
              ProviderDetailsBloc(ServiceProviderDataSource())),
      BlocProvider(
          create: (context) =>
              ServiceProviderSearchBloc(ServiceProviderSearchDataSource())),
      BlocProvider(
          create: (context) => ServiceSearchBloc(ServiceRemoteRepository())),
      BlocProvider(
          create: (context) =>
              ProfessionSpecificBloc(ServiceProviderDataSource())),
      BlocProvider(
          create: (context) =>
              LocationBloc(getCurrentLocation: GetCurrentLocation())),
      BlocProvider(
          create: (context) =>
              LocationBloc(getCurrentLocation: GetCurrentLocation())),
      BlocProvider(
          create: (context) => ProvidersByLocationBloc(
              GetProvidersWithinRadius(ServiceProviderDataSource()))),
      BlocProvider(
          create: (context) => BookingBloc(BookingRemotedataSource())),
      BlocProvider(
          create: (context) => RequestedBookingsBloc(BookingUseCase())),
      BlocProvider(create: (context) => TopNavBarBloc()),
      BlocProvider(
          create: (context) => AcceptedBookingsBloc(BookingUseCase())),
      BlocProvider(create: (context) => PaymentBloc(RazorpayService())),
      BlocProvider(
          create: (context) => CompletedBookingsBloc(BookingUseCase())),
      BlocProvider(create: (context) => ChatBloc()),
      BlocProvider(
          create: (context) =>
              UserDetailsBloc(UserDetails(UserDatasource()))),
      BlocProvider(create: (context) => ServiceProviderSortingBloc()),
      BlocProvider(
          create: (context) => ConversationBloc(FirebaseChatDatasource())),
      BlocProvider(
          create: (context) => ProviderStatsBloc(ServiceProviderDataSource()))
    ],
      child: MaterialApp(
        title: 'Fixit preview',
        theme: buildFixitTheme(),
        debugShowCheckedModeBanner: false,
        // ?screen=listing opens a single screen directly; the default is the
        // tabbed app so the bottom navigation can be exercised.
        home: _screenFor(Uri.base.queryParameters['screen']),
      ),
    );
  }
}
