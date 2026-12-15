import 'package:fixit/features/service_provider/data/data_sources/service_provider_data_source.dart';
import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_listing_body.dart';
import 'package:fixit/features/service_provider/data/data_sources/service_provider_search.dart';
import 'package:fixit/features/service_provider/presentation/bloc/profession_specific_bloc/profession_specific_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/search_bloc/service_provider_search_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/service_provider_bloc/service_provider_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/service_provider_sorting_bloc/service_provider_sorting_bloc.dart';
import 'package:fixit/features/service_provider/presentation/screen/profession_specific_provider_screen.dart';
import 'package:fixit/features/service_provider/presentation/screen/service_provider_listing_screen.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Screenshot harness for the three provider listing states, side by side on a
/// phone-sized frame each. Not part of the app build:
///   flutter build web -t tool/preview/provider_listing.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyBIL2QGPyrbqyCXF9sCP_m0lrhvr6gK2oM',
      appId: '1:697886710494:android:773bddd5f8e39041c3004f',
      messagingSenderId: '697886710494',
      projectId: 'fixit-1b8b8',
      storageBucket: 'fixit-1b8b8.appspot.com',
    ),
  );
  runApp(const PreviewApp());
}

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    if (Uri.base.queryParameters['scale'] == '2') {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildFixitTheme(),
        home: Scaffold(
          backgroundColor: const Color(0xFFE7EDF5),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: _Frame(
              label: 'longest trade at 2.0 text scale',
              textScale: 2,
              child: Builder(
                builder: (BuildContext context) => ProviderListingBody(
                  providers: _longestTrades(),
                  trade: 'Longest trade',
                  onOpen: (_) {},
                  onBrowseOther: () {},
                ),
              ),
            ),
          ),
        ),
      );
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildFixitTheme(),
      home: Scaffold(
        backgroundColor: const Color(0xFFE7EDF5),
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _Frame(
                label: 'one provider (Plumbing)',
                child: BlocProvider<ProfessionSpecificBloc>(
                  create: (_) =>
                      ProfessionSpecificBloc(ServiceProviderDataSource()),
                  child: const ProfessionSpecificProviderScreen(
                    profession: 'Plumbing',
                  ),
                ),
              ),
              _Frame(
                label: 'no provider (Carpenter)',
                child: BlocProvider<ProfessionSpecificBloc>(
                  create: (_) =>
                      ProfessionSpecificBloc(ServiceProviderDataSource()),
                  child: const ProfessionSpecificProviderScreen(
                    profession: 'Carpenter',
                  ),
                ),
              ),
              _Frame(
                label: 'grid (all verified providers)',
                child: MultiBlocProvider(
                  providers: <BlocProvider<dynamic>>[
                    BlocProvider<ServiceProviderBloc>(
                      create: (_) => ServiceProviderBloc(
                        ServiceProviderDataSource(),
                      )..add(GetServiceProvider()),
                    ),
                    BlocProvider<ServiceProviderSearchBloc>(
                      create: (_) =>
                          ServiceProviderSearchBloc(ServiceProviderSearchDataSource()),
                    ),
                    BlocProvider<ServiceProviderSortingBloc>(
                      create: (_) => ServiceProviderSortingBloc(),
                    ),
                  ],
                  child: const ServiceProviderListingScreen(),
                ),
              ),
              _Frame(
                label: 'longest trade (layout test, not live data)',
                child: Builder(
                  builder: (BuildContext context) => ProviderListingBody(
                    providers: _longestTrades(),
                    trade: 'Longest trade',
                    onOpen: (_) {},
                    onBrowseOther: () {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The two longest trade names in the Services collection, as literals. Not
/// live data: this frame exists to prove a long trade renders in full.
List<ProviderListingItem> _longestTrades() {
  return <ProviderListingItem>[
    ProviderListingItem.fromDocument(
      const <String, dynamic>{
        'id': 'x1',
        'name': 'Interior fit-out',
        'serviceArea': 'Interior Designing',
        'serviceTypes': '10-20 k.m',
        'hourlyPay': '450',
        'experience': '4-5 years',
        'isVerified': true,
      },
      completedJobs: 3,
    ),
    ProviderListingItem.fromDocument(
      const <String, dynamic>{
        'id': 'x2',
        'name': 'Appliance care',
        'serviceArea': 'Appliance Service',
        'serviceTypes': '20+ k.m',
        'hourlyPay': '300',
        'experience': '2-4 years',
        'isVerified': true,
      },
      completedJobs: 0,
    ),
  ];
}

class _Frame extends StatelessWidget {
  final String label;
  final Widget child;
  final double textScale;

  const _Frame({
    required this.label,
    required this.child,
    this.textScale = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 8, left: 2),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5A6472),
              ),
            ),
          ),
          SizedBox(
            width: 390,
            height: 844,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: MediaQuery(
                data: MediaQueryData(
                  size: const Size(390, 844),
                  devicePixelRatio: 1,
                  textScaler: TextScaler.linear(textScale),
                ),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
