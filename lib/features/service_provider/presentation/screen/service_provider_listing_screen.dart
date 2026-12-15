import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/service_provider/presentation/bloc/search_bloc/service_provider_search_bloc.dart';
import 'package:fixit/features/service_provider/presentation/bloc/service_provider_bloc/service_provider_bloc.dart';
import 'package:fixit/features/service_provider/presentation/screen/search_by_location_screen.dart';
import 'package:fixit/features/service_provider/presentation/screen/service_provider_details_screen.dart';
import 'package:fixit/features/service_provider/presentation/widgets/service_provider_widget.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Every pro, with search, on glass.
///
/// Same blocs, same search events, same destination for a tap. The backdrop is
/// fixed and the list scrolls over it; the title and the search field sit on a
/// real blur so rows smear as they pass underneath.
class ServiceProviderListingScreen extends StatelessWidget {
  const ServiceProviderListingScreen({super.key});

  /// Height of the bar's own content, below the status bar.
  static const double _barContentHeight = 136;

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    context.read<ServiceProviderBloc>().add(GetServiceProvider());
    final double topInset = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: Stack(
        children: [
          const Positioned.fill(child: FixitMeshBackdrop()),
          Positioned.fill(
            child: _buildBasedOnState(context, topInset + _barContentHeight),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: FixitGlassBar(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  FixitSpace.gutter,
                  topInset + FixitSpace.space2,
                  FixitSpace.gutter,
                  FixitSpace.space3 + 2,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (Navigator.of(context).canPop()) ...[
                          _GlassCircleButton(
                            icon: Icons.arrow_back_rounded,
                            tooltip: 'Back',
                            onTap: () => Navigator.of(context).maybePop(),
                          ),
                          const SizedBox(width: FixitSpace.space3),
                        ],
                        Expanded(
                          child: Text(
                            'Service providers',
                            style: FixitType.titleXl
                                .copyWith(color: FixitColors.onBrand),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: FixitSpace.space3),
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: searchController,
                      builder: (context, value, _) {
                        return FixitSearchField(
                          controller: searchController,
                          hint: 'Search skilled workers',
                          onBrand: true,
                          onChanged: (String text) {
                            context
                                .read<ServiceProviderSearchBloc>()
                                .add(ServiceProviderSearch(text));
                          },
                          action: value.text.isEmpty
                              ? _GlassCircleButton(
                                  icon: Icons.my_location_rounded,
                                  tooltip: 'Search by location',
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (ctx) =>
                                            const SearchByLocationScreen(),
                                      ),
                                    );
                                  },
                                )
                              : _GlassCircleButton(
                                  icon: Icons.close_rounded,
                                  tooltip: 'Clear',
                                  onTap: () {
                                    searchController.clear();
                                    context
                                        .read<ServiceProviderSearchBloc>()
                                        .add(ServiceProviderSearch(''));
                                  },
                                ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasedOnState(BuildContext context, double topPadding) {
    return BlocBuilder<ServiceProviderSearchBloc, ServiceProviderSearchState>(
      builder: (context, searchState) {
        if (searchState is SearchCompleted) {
          if (searchState.providers.isEmpty) {
            return _stateBelowBar(
              topPadding,
              const FixitEmptyState(
                icon: Icons.person_search_rounded,
                title: 'No pros match that',
                message: 'Try a different name or trade.',
              ),
            );
          }
          return _ProviderList(
            providers: searchState.providers,
            topPadding: topPadding,
          );
        } else if (searchState is SearchError) {
          return _stateBelowBar(
            topPadding,
            const FixitErrorState(
              title: 'Search is off right now',
              message: 'Search is not available right now.',
            ),
          );
        }
        return BlocBuilder<ServiceProviderBloc, ServiceProviderState>(
          builder: (context, state) {
            if (state is ServiceProviderLoaded) {
              if (state.providers.isEmpty) {
                return _stateBelowBar(
                  topPadding,
                  const FixitEmptyState(
                    icon: Icons.person_search_rounded,
                    title: 'No pros yet',
                    message: 'Pros will appear here once they join.',
                  ),
                );
              }
              return _ProviderList(
                providers: state.providers,
                topPadding: topPadding,
              );
            } else if (state is ServiceProviderError) {
              return _stateBelowBar(
                topPadding,
                FixitErrorState(
                  title: 'We could not load the pros',
                  message: 'Check your connection and try again.',
                  onRetry: () => context
                      .read<ServiceProviderBloc>()
                      .add(GetServiceProvider()),
                ),
              );
            }
            return _stateBelowBar(
              topPadding,
              const FixitLoadingState(label: 'Loading pros'),
            );
          },
        );
      },
    );
  }

  Widget _stateBelowBar(double topPadding, Widget child) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: child,
    );
  }
}

class _ProviderList extends StatelessWidget {
  final List<Map<String, dynamic>> providers;
  final double topPadding;

  const _ProviderList({required this.providers, required this.topPadding});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        topPadding,
        FixitSpace.gutter,
        FixitSpace.lg + FixitSpace.md,
      ),
      itemCount: providers.length,
      separatorBuilder: (_, __) => const SizedBox(height: FixitSpace.space3),
      itemBuilder: (context, index) {
        final provider = providers[index];
        return ServiceProviderCard(
          name: provider['name'] ?? '',
          profession: provider['serviceArea'] ?? '',
          imageUrl: provider['profileImage'] ?? '',
          rating: (provider['rating'] as num?)?.toDouble() ?? 0,
          onDetailsPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) =>
                    ServiceProviderDetailsScreen(id: provider['id']),
              ),
            );
          },
        );
      },
    );
  }
}

/// A small round button for the bar: translucent white on the blur.
class _GlassCircleButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _GlassCircleButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withOpacity(0.16),
        shape: const CircleBorder(
          side: BorderSide(color: Color(0x33FFFFFF)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 38,
            height: 38,
            child: Icon(icon, size: 19, color: FixitColors.onBrand),
          ),
        ),
      ),
    );
  }
}
