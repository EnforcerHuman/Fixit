import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// One provider in the comparison grid.
///
/// Row order follows the order a person decides in: who is this, do they cover
/// my trade and area, what does it cost, will they turn up, and only then the
/// action. The action is a text link rather than a filled button so the rate
/// stays the loudest thing on the tile and the eye can run down the price
/// column. The whole tile takes the tap.
///
/// There is no photo slot and no star row: every `profileImage` URL in the
/// project answers 402 and `rating` is 0 on every document, so drawing either
/// would be inventing a value.
class ProviderTile extends StatelessWidget {
  final ProviderListingItem provider;
  final VoidCallback onTap;

  /// Fixed so tiles line up across a row and the price column can be scanned.
  static const double height = 230;

  const ProviderTile({
    super.key,
    required this.provider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: FixitCard(
        onTap: onTap,
        radius: FixitRadius.lg,
        padding: const EdgeInsets.fromLTRB(
          FixitSpace.space3,
          FixitSpace.space3,
          FixitSpace.space3,
          10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Reserved even when the provider is unverified, so names and rates
            // stay on the same line across the row.
            SizedBox(
              height: 22,
              child: provider.isVerified
                  ? const Align(
                      alignment: Alignment.centerLeft,
                      child: FixitStatusChip(
                        'Verified',
                        tone: FixitStatusTone.success,
                        dot: true,
                        compact: true,
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: 9),
            SizedBox(
              height: 39,
              child: Text(
                provider.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: FixitType.titleM.copyWith(
                  height: 1.22,
                  letterSpacing: -0.1,
                ),
              ),
            ),
            const SizedBox(height: 3),
            // The trade is the field that says whether this provider does the
            // job at all, so it always renders in full; the travel radius is the
            // least important thing on the tile and moves to its own quiet line.
            SizedBox(
              height: 34,
              child: Text(
                provider.trade.isEmpty ? 'Service provider' : provider.trade,
                maxLines: 2,
                style: FixitType.small.copyWith(
                  fontSize: 12.5,
                  height: 1.35,
                  color: FixitColors.textSecondary,
                ),
              ),
            ),
            if (provider.radius.isNotEmpty)
              Text(
                'Travels ${provider.radius}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FixitType.small.copyWith(
                  fontSize: 11.5,
                  height: 1.3,
                  color: FixitColors.textMuted,
                ),
              ),
            const SizedBox(height: 6),
            _Price(provider: provider),
            const SizedBox(height: 5),
            SizedBox(height: 17, child: _Trust(provider: provider)),
            const Spacer(),
            FixitTextLink(
              'Book',
              onPressed: onTap,
              icon: Icons.arrow_forward_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _Price extends StatelessWidget {
  final ProviderListingItem provider;
  const _Price({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (!provider.hasRate) {
      return Text(
        provider.rateLabel,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: FixitType.label.copyWith(
          fontSize: 13.5,
          color: FixitColors.textMuted,
        ),
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: <Widget>[
        Flexible(
          child: Text(
            provider.rateLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FixitType.titleL.copyWith(
              fontSize: 21,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(width: 3),
        Text(
          '/hour',
          style: FixitType.label.copyWith(
            fontSize: 11.5,
            color: FixitColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _Trust extends StatelessWidget {
  final ProviderListingItem provider;
  const _Trust({required this.provider});

  @override
  Widget build(BuildContext context) {
    final int? jobs = provider.completedJobs;
    // Unknown is not zero: while the count loads the line stays blank rather
    // than claiming the provider is new.
    if (jobs == null) return const SizedBox.shrink();

    final String proof = jobs > 0
        ? '$jobs ${jobs == 1 ? 'job' : 'jobs'} done'
        : 'New on Fixit';

    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          TextSpan(
            text: proof,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: provider.isNew
                  ? FixitColors.brand
                  : FixitColors.textPrimary,
            ),
          ),
          if (provider.experience.isNotEmpty)
            TextSpan(
              text: ' · ${provider.experience}',
              style: const TextStyle(color: FixitColors.textSecondary),
            ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontFamily: FixitType.family,
        fontSize: 12,
        height: 1.35,
      ),
    );
  }
}
