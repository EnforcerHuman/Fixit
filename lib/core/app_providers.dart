import 'package:fixit/features/Profile/data/user_datasource.dart';
import 'package:fixit/features/Profile/domain/usecases/user_details.dart';
import 'package:fixit/features/Profile/presentation/bloc/user_details/user_details_bloc.dart';
import 'package:fixit/features/authentication/data/datasources/firebase_phone_auth_services.dart';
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
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


/// The bloc graph the app runs on, kept in one place so the app entrypoint and
/// the screen preview harness start from exactly the same wiring.
class AppProviders extends StatelessWidget {
  final Widget child;
  const AppProviders({super.key, required this.child});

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
      child: child,
    );
  }
}
