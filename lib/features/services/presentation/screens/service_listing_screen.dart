import 'package:fixit/common/common_widgets/custom_search_bar.dart';
import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/services/presentation/bloc/service_search_bloc/service_search_bloc.dart';
import 'package:fixit/features/services/presentation/bloc/services_bloc/services_bloc.dart';
import 'package:fixit/features/services/presentation/widgets/search_results_grid.dart';
import 'package:fixit/features/services/presentation/widgets/service_listing_grid.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Every service Fixit offers, with search. Same two blocs and the same search
/// events as before; the chrome is the design system.
class ServiceListingScreen extends StatelessWidget {
  const ServiceListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FixitPageHeader(
              title: 'Services',
              onBack: () => Navigator.of(context).maybePop(),
            ),
            CustomSearchBar(
              controller: searchController,
              hint: 'Search services',
              onSearchChanged: (value) {
                context.read<ServiceSearchBloc>().add(SearchService(value!));
              },
              onIconPressed: () {},
            ),
            Expanded(
              child: BlocBuilder<ServiceSearchBloc, ServiceSearchState>(
                builder: (context, searchState) {
                  if (searchState is ServiceSearchCompleted) {
                    if (searchState.services.isEmpty) {
                      return const FixitEmptyState(
                        icon: Icons.search_off_rounded,
                        title: 'No services match that',
                        message:
                            'Try a shorter word, like "plumbing" or "cleaning".',
                      );
                    }
                    return SearchResultsGrid(services: searchState.services);
                  } else if (searchState is ServiceSearchFailed) {
                    return const FixitEmptyState(
                      icon: Icons.search_off_rounded,
                      title: 'No services found',
                      message: 'Try a different word.',
                    );
                  } else if (searchState is ServiceSearchError) {
                    return const FixitErrorState(
                      title: 'Search is off right now',
                      message: 'Search is not available right now.',
                    );
                  }
                  return BlocBuilder<ServicesBloc, ServicesState>(
                    builder: (context, state) {
                      if (state is ServicesLoaded) {
                        return ServiceListingGrid(services: state.services);
                      } else if (state is ServicesLoading) {
                        return const FixitLoadingState(label: 'Loading services');
                      }
                      return const FixitEmptyState(
                        icon: Icons.home_repair_service_rounded,
                        title: 'No services yet',
                        message:
                            'Services will appear here once they are added.',
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
