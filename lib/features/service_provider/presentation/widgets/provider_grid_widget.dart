import 'package:fixit/features/service_provider/data/data_sources/service_provider_data_source.dart';
import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/features/service_provider/presentation/screen/service_provider_details_screen.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_listing_body.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_tile.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Provider grid shared by the all-providers screen and the location results.
///
/// Holds the completed-booking stream in state so a rebuild does not open a new
/// Firestore listener, and passes each tile only what the document actually
/// contains. This replaced the older card grid that fell back to
/// `rating ?? 4` and a placeholder image URL, both of which printed values the
/// database does not hold.
class ProviderGridWidget extends StatefulWidget {
  final List<Map<String, dynamic>> providers;

  /// Space the grid leaves for whatever sits above it (the glass bar).
  final EdgeInsetsGeometry padding;

  /// Injectable for tests; the app leaves this null.
  final Stream<Map<String, int>>? jobCounts;

  const ProviderGridWidget({
    super.key,
    required this.providers,
    this.padding = const EdgeInsets.fromLTRB(
      FixitSpace.gutter,
      14,
      FixitSpace.gutter,
      FixitSpace.space6,
    ),
    this.jobCounts,
  });

  @override
  State<ProviderGridWidget> createState() => _ProviderGridWidgetState();
}

class _ProviderGridWidgetState extends State<ProviderGridWidget> {
  late final Stream<Map<String, int>> _counts =
      widget.jobCounts ?? ServiceProviderDataSource().getCompletedJobCounts();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Map<String, int>>(
      stream: _counts,
      builder: (
        BuildContext context,
        AsyncSnapshot<Map<String, int>> snapshot,
      ) {
        final Map<String, int>? completed = snapshot.data;
        final List<ProviderListingItem> items = ProviderListingItem
            .cheapestFirst(widget.providers
                .map((Map<String, dynamic> doc) =>
                    ProviderListingItem.fromDocument(
                      doc,
                      completedJobs: completed == null
                          ? null
                          : (completed[doc['id']] ?? 0),
                    ))
                .toList());

        return GridView.builder(
          padding: widget.padding,
          gridDelegate: ProviderListingBody.gridDelegateOf(context),
          itemCount: items.length,
          itemBuilder: (BuildContext context, int index) {
            final ProviderListingItem provider = items[index];
            return ProviderTile(
              provider: provider,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (BuildContext ctx) =>
                        ServiceProviderDetailsScreen(id: provider.id),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
