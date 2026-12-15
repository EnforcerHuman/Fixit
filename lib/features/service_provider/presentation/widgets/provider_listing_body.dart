import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_confirm_card.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_tile.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The three listing states, chosen by how many providers a trade actually has.
///
/// Today most trades have exactly one, so the confirmation card is the common
/// case rather than a fallback. The grid only appears once there is something
/// to compare, and the empty state names the trade instead of printing a bare
/// "no provider available".
class ProviderListingBody extends StatelessWidget {
  final List<ProviderListingItem> providers;
  final String trade;
  final void Function(ProviderListingItem provider) onOpen;
  final VoidCallback onBrowseOther;

  const ProviderListingBody({
    super.key,
    required this.providers,
    required this.trade,
    required this.onOpen,
    required this.onBrowseOther,
  });

  /// The grid follows the text size. Two columns at the default size; one
  /// column once the system font is large enough that a half-width tile can no
  /// longer hold a rate, a trade and a job count without cutting them. The row
  /// height comes from the tile, so a row is always the same height.
  static SliverGridDelegate gridDelegateOf(BuildContext context) {
    final double scale = ProviderTile.scaleOf(context);
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: scale >= 1.4 ? 1 : 2,
      crossAxisSpacing: FixitSpace.space3,
      mainAxisSpacing: FixitSpace.space3,
      mainAxisExtent: ProviderTile.heightOf(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (providers.isEmpty) {
      return FixitEmptyState(
        icon: Icons.location_on_outlined,
        title: 'No providers for $trade yet',
        message:
            'Providers list themselves from the Fixit provider app. When one '
            'lists in your area they appear here with their rate and what they '
            'have done.',
        actionLabel: 'Browse other services',
        onAction: onBrowseOther,
      );
    }

    final List<ProviderListingItem> sorted =
        ProviderListingItem.cheapestFirst(providers);

    if (sorted.length == 1) {
      final ProviderListingItem only = sorted.first;
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          FixitSpace.gutter,
          FixitSpace.space4,
          FixitSpace.gutter,
          FixitSpace.space6,
        ),
        child: ProviderConfirmCard(
          provider: only,
          onBook: () => onOpen(only),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        14,
        FixitSpace.gutter,
        FixitSpace.space6,
      ),
      gridDelegate: gridDelegateOf(context),
      itemCount: sorted.length,
      itemBuilder: (BuildContext context, int index) {
        final ProviderListingItem provider = sorted[index];
        return ProviderTile(
          provider: provider,
          onTap: () => onOpen(provider),
        );
      },
    );
  }
}

/// The quiet "cheapest first" line that sits above the grid.
///
/// The app sorts by rate already; this states which order is in force rather
/// than pretending to be a control with one option.
class ProviderSortNote extends StatelessWidget {
  const ProviderSortNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        14,
        FixitSpace.gutter,
        0,
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.swap_vert_rounded,
            size: 15,
            color: FixitColors.textMuted,
          ),
          const SizedBox(width: 5),
          Text(
            'Cheapest first',
            style: FixitType.label.copyWith(color: FixitColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
