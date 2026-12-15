import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The brand header at the top of home: the wordmark chip, the greeting, the
/// avatar that opens profile, the headline and the search pill.
///
/// It fetches nothing itself. It is handed the name the user details bloc has
/// already loaded, so home keeps one place that talks to the account.
class HomeHeader extends StatelessWidget {
  final String name;
  final VoidCallback onAvatarTap;
  final VoidCallback onSearchTap;
  final VoidCallback? onBrandTap;

  const HomeHeader({
    super.key,
    required this.name,
    required this.onAvatarTap,
    required this.onSearchTap,
    this.onBrandTap,
  });

  @override
  Widget build(BuildContext context) {
    return FixitHero(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        FixitSpace.space2,
        FixitSpace.gutter,
        FixitSpace.space6,
      ),
      bottomRadius: FixitRadius.nav,
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                FixitBrandChip(onTap: onBrandTap),
                const Spacer(),
                FixitGreeting(name: name),
                const SizedBox(width: FixitSpace.space3),
                if (name.trim().isEmpty)
                  _SignedOutAvatar(onTap: onAvatarTap)
                else
                  FixitAvatar(
                    name: name,
                    size: 44,
                    onBrand: true,
                    onTap: onAvatarTap,
                  ),
              ],
            ),
            const SizedBox(height: FixitSpace.space5),
            Text(
              'What needs fixing today?',
              style: FixitType.displayOnDark.copyWith(
                fontSize: 31,
                height: 1.12,
                letterSpacing: -0.8,
              ),
            ),
            const SizedBox(height: FixitSpace.space5),
            _SearchPill(onTap: onSearchTap),
          ],
        ),
      ),
    );
  }
}

/// The search field. It is a button, not an input: tapping it opens the services
/// screen, which is where search actually runs. A field that accepts typing and
/// then does nothing would be a fake affordance.
class _SearchPill extends StatelessWidget {
  final VoidCallback onTap;

  const _SearchPill({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FixitColors.brand200,
      borderRadius: BorderRadius.circular(FixitRadius.pill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FixitRadius.pill),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(FixitSpace.space4, 7, 7, 7),
          child: Row(
            children: [
              Icon(
                Icons.search_rounded,
                size: 21,
                color: FixitColors.brandInk.withOpacity(0.62),
              ),
              const SizedBox(width: FixitSpace.space3),
              Expanded(
                child: Text(
                  'Try "AC repair" or "plumber"',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.body.copyWith(
                    fontSize: 15,
                    color: FixitColors.brandInk.withOpacity(0.62),
                  ),
                ),
              ),
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: FixitColors.heroGradient,
                  borderRadius: BorderRadius.circular(FixitRadius.md),
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 21,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Until the account read lands (or when nobody is signed in) the avatar shows
/// a person, not a question mark.
class _SignedOutAvatar extends StatelessWidget {
  final VoidCallback onTap;

  const _SignedOutAvatar({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: FixitGlass(
        radius: FixitRadius.pill,
        padding: EdgeInsets.zero,
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: const Icon(
            Icons.person_rounded,
            size: 22,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
