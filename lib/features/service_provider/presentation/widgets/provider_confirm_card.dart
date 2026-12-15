import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The confirmation card used when a trade has exactly one provider.
///
/// The grid is a comparison and a comparison of one is not a choice, so the
/// single case gets a full-width card that can carry the two facts a tile has
/// no room for: the experience band and the working hours. The action stays a
/// solid button here, because on this screen the action is the point.
class ProviderConfirmCard extends StatelessWidget {
  final ProviderListingItem provider;
  final VoidCallback onBook;

  const ProviderConfirmCard({
    super.key,
    required this.provider,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      radius: FixitRadius.xl,
      shadow: FixitElevation.floating,
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.space4,
        FixitSpace.space4,
        FixitSpace.space4,
        15,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (provider.isVerified)
                      const FixitStatusChip(
                        'Verified',
                        tone: FixitStatusTone.success,
                        dot: true,
                        compact: true,
                      ),
                    const SizedBox(height: 9),
                    Text(
                      provider.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FixitType.titleL.copyWith(letterSpacing: -0.2),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      provider.metaLabel,
                      maxLines: 2,
                      style: FixitType.small.copyWith(
                        height: 1.4,
                        color: FixitColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    provider.rateLabel,
                    style: provider.hasRate
                        ? FixitType.titleXl.copyWith(letterSpacing: -0.5)
                        : FixitType.small.copyWith(
                            fontWeight: FontWeight.w600,
                            color: FixitColors.textMuted,
                          ),
                  ),
                  if (provider.hasRate) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      'per hour',
                      style: FixitType.overline.copyWith(
                        fontSize: 11,
                        color: FixitColors.textMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          _Fact(
            icon: provider.isVerified
                ? Icons.verified_user_outlined
                : Icons.gpp_maybe_outlined,
            children: <InlineSpan>[
              TextSpan(
                text: provider.isVerified
                    ? 'Verified by Fixit'
                    : 'Not verified yet',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (provider.isVerified)
                const TextSpan(text: ' — documents checked before listing'),
            ],
          ),
          if (provider.completedJobs != null)
            _Fact(
              icon: Icons.receipt_long_outlined,
              children: <InlineSpan>[
                TextSpan(
                  text: provider.completedJobs! > 0
                      ? '${provider.completedJobs} '
                          '${provider.completedJobs == 1 ? 'job' : 'jobs'} '
                          'completed on Fixit'
                      : 'New on Fixit',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (provider.completedJobs == 0)
                  const TextSpan(text: ' — no completed jobs yet'),
              ],
            ),
          if (provider.experience.isNotEmpty)
            _Fact(
              icon: Icons.timelapse_rounded,
              children: <InlineSpan>[
                TextSpan(
                  text: provider.experience,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const TextSpan(text: ' of experience'),
              ],
            ),
          if (provider.hours.isNotEmpty)
            _Fact(
              icon: Icons.event_available_outlined,
              children: <InlineSpan>[
                const TextSpan(text: 'Works '),
                TextSpan(
                  text: provider.hours,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          const SizedBox(height: 15),
          FixitButton(
            'Book ${provider.name}',
            onPressed: onBook,
            size: FixitButtonSize.medium,
          ),
          if (provider.hasRate) ...<Widget>[
            const SizedBox(height: 9),
            Center(
              child: Text(
                'Rate is set by the provider and billed per hour.',
                textAlign: TextAlign.center,
                style: FixitType.small.copyWith(
                  fontSize: 11.5,
                  color: FixitColors.textMuted,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  final IconData icon;
  final List<InlineSpan> children;

  const _Fact({required this.icon, required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: FixitColors.brandSoft,
              borderRadius: BorderRadius.circular(FixitRadius.sm),
            ),
            child: Icon(icon, size: 14, color: FixitColors.brand),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text.rich(
              TextSpan(children: children),
              style: FixitType.small.copyWith(
                height: 1.45,
                color: FixitColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
