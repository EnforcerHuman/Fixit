import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

class OnBoardingPage extends StatelessWidget {
  final Map pObj;
  const OnBoardingPage({super.key, required this.pObj});

  @override
  Widget build(BuildContext context) {
    final Size media = MediaQuery.sizeOf(context);
    final String? photo = pObj['photo']?.toString();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: media.width,
            height: media.height * 0.52,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                FixitSpace.space5,
                FixitSpace.space2,
                FixitSpace.space5,
                0,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(FixitRadius.xl),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (photo == null || photo.isEmpty)
                      _Fallback(image: pObj['image'].toString())
                    else
                      Image.asset(
                        photo,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.medium,
                        errorBuilder: (_, __, ___) =>
                            _Fallback(image: pObj['image'].toString()),
                      ),
                    Positioned(
                      left: FixitSpace.space3,
                      right: FixitSpace.space3,
                      bottom: FixitSpace.space3,
                      child: FixitGlass(
                        radius: FixitRadius.lg,
                        strong: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: FixitSpace.space3,
                          vertical: FixitSpace.space2,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.verified_user_outlined,
                              size: 18,
                              color: FixitColors.brand,
                            ),
                            const SizedBox(width: FixitSpace.space2),
                            Text(
                              'Verified pros',
                              style: FixitType.bodyStrong.copyWith(
                                fontSize: 13,
                                color: FixitColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pObj['title'].toString(),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontSize: 26,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  pObj['subtitle'].toString(),
                  style: const TextStyle(
                    color: FixitColors.textSecondary,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The gradient and dots from the design, kept as the fallback for when the
/// photo is not in the bundle.
class _Fallback extends StatelessWidget {
  final String image;
  const _Fallback({required this.image});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: FixitColors.heroGradient,
          ),
          child: const FixitDotGrid(),
        ),
        Center(
          child: FixitMark(size: 72),
        ),
      ],
    );
  }
}
