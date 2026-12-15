import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/service_provider/data/data_sources/service_provider_data_source.dart';
import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/features/service_provider/presentation/bloc/profession_specific_bloc/profession_specific_bloc.dart';
import 'package:fixit/features/service_provider/presentation/screen/service_provider_details_screen.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_listing_body.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_tile.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Every provider for one trade.
///
/// Three states, picked by how many providers the trade actually has: a
/// confirmation card for one, the comparison grid for two or more, and a named
/// empty state for none. Every value shown comes from the provider document or
/// from a count over Bookings.
class ProfessionSpecificProviderScreen extends StatefulWidget {
  final String profession;

  /// Injectable so widget tests can pump the screen without Firebase. In the
  /// app this stays null and the real completed-booking counts are used.
  final Stream<Map<String, int>>? jobCounts;

  const ProfessionSpecificProviderScreen({
    super.key,
    required this.profession,
    this.jobCounts,
  });

  @override
  State<ProfessionSpecificProviderScreen> createState() =>
      _ProfessionSpecificProviderScreenState();
}

class _ProfessionSpecificProviderScreenState
    extends State<ProfessionSpecificProviderScreen> {
  /// Created once: a new stream per build would open a Firestore listener on
  /// every rebuild.
  late final Stream<Map<String, int>> _counts = widget.jobCounts ??
      ServiceProviderDataSource().getCompletedJobCounts();

  @override
  void initState() {
    super.initState();
    context
        .read<ProfessionSpecificBloc>()
        .add(FetchProvidersByProfession(widget.profession));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: BlocBuilder<ProfessionSpecificBloc, ProfessionSpecificState>(
        builder: (BuildContext context, ProfessionSpecificState state) {
          final int? count =
              state is ProfessionSpecificLoaded ? state.providers.length : null;
          return Column(
            children: <Widget>[
              _Header(trade: widget.profession, count: count),
              if (count == null || count > 1) const ProviderSortNote(),
              Expanded(child: _body(context, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _body(BuildContext context, ProfessionSpecificState state) {
    if (state is ProfessionSpecificLoading) {
      return const _LoadingGrid();
    }
    if (state is ProfessionSpecificError) {
      return FixitErrorState(
        title: 'We could not load the providers',
        message: state.message,
        onRetry: () => context
            .read<ProfessionSpecificBloc>()
            .add(FetchProvidersByProfession(widget.profession)),
      );
    }
    if (state is ProfessionSpecificLoaded) {
      return StreamBuilder<Map<String, int>>(
        stream: _counts,
        builder: (
          BuildContext context,
          AsyncSnapshot<Map<String, int>> snapshot,
        ) {
          final Map<String, int>? completed = snapshot.data;
          final List<ProviderListingItem> items = state.providers
              .map((Map<String, dynamic> doc) =>
                  ProviderListingItem.fromDocument(
                    doc,
                    completedJobs:
                        completed == null ? null : (completed[doc['id']] ?? 0),
                  ))
              .toList();
          return ProviderListingBody(
            providers: items,
            trade: widget.profession,
            onOpen: (ProviderListingItem provider) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext ctx) =>
                      ServiceProviderDetailsScreen(id: provider.id),
                ),
              );
            },
            onBrowseOther: () => Navigator.of(context).maybePop(),
          );
        },
      );
    }
    return const SizedBox.shrink();
  }
}

/// Skeleton tiles in the grid's own shape, so the screen does not jump when the
/// providers arrive.
class _LoadingGrid extends StatelessWidget {
  const _LoadingGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        FixitSpace.space4,
        FixitSpace.gutter,
        FixitSpace.space6,
      ),
      gridDelegate: ProviderListingBody.gridDelegateOf(context),
      itemCount: 4,
      itemBuilder: (BuildContext context, int index) => FixitSkeleton(
        height: ProviderTile.heightOf(context),
        radius: FixitRadius.lg,
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String trade;
  final int? count;

  const _Header({required this.trade, required this.count});

  String get _subtitle {
    final int? total = count;
    if (total == null) return 'Rates are per hour, set by the provider';
    if (total == 0) return 'Providers listed on Fixit';
    if (total == 1) return '1 provider listed · rate is per hour';
    return '$total providers listed · rates are per hour';
  }

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.of(context).padding.top;
    return FixitHero(
      padding: EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        topInset + FixitSpace.space2,
        FixitSpace.gutter,
        FixitSpace.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              FixitGlass(
                blur: 0,
                radius: FixitRadius.md,
                padding: EdgeInsets.zero,
                child: SizedBox(
                  width: 38,
                  height: 38,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    tooltip: 'Back',
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      size: 18,
                      color: FixitColors.onBrand,
                    ),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text('SERVICE PROVIDERS', style: FixitType.overlineOnDark),
          const SizedBox(height: 6),
          Text(
            trade,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: FixitType.display.copyWith(color: FixitColors.onBrand),
          ),
          const SizedBox(height: 8),
          Text(
            _subtitle,
            style: FixitType.small.copyWith(
              height: 1.4,
              color: FixitColors.onBrandMuted,
            ),
          ),
        ],
      ),
    );
  }
}
