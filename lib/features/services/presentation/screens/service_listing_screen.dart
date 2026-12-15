import 'package:fixit/common/widgets/state_views.dart';
import 'package:fixit/features/services/presentation/bloc/services_bloc/services_bloc.dart';
import 'package:fixit/features/services/presentation/widgets/search_results_grid.dart';
import 'package:fixit/features/services/presentation/widgets/service_listing_grid.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fixit/common/common_widgets/custom_search_bar.dart';
import 'package:fixit/features/services/presentation/bloc/service_search_bloc/service_search_bloc.dart';

class ServiceListingScreen extends StatelessWidget {
  const ServiceListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Services'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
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
                      return const EmptyStateView(
                        icon: Icons.search_off_rounded,
                        title: 'No services match that',
                        message:
                            'Try a shorter word, like "plumbing" or "cleaning".',
                      );
                    }
                    return SearchResultsGrid(services: searchState.services);
                  } else if (searchState is ServiceSearchFailed) {
                    return const EmptyStateView(
                      icon: Icons.search_off_rounded,
                      title: 'No services found',
                      message: 'Try a different word.',
                    );
                  } else if (searchState is ServiceSearchError) {
                    return const ErrorStateView(
                      message: 'Search is not available right now.',
                    );
                  }
                  return BlocBuilder<ServicesBloc, ServicesState>(
                    builder: (context, state) {
                      if (state is ServicesLoaded) {
                        return ServiceListingGrid(services: state.services);
                      } else if (state is ServicesLoading) {
                        return const Center(
                            child: CircularProgressIndicator());
                      }
                      return const EmptyStateView(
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
