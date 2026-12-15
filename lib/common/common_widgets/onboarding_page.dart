import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// One onboarding page: a tall rounded hero card with a glass caption over it,
/// then the headline and the supporting sentence.
class OnBoardingPage extends StatelessWidget {
  final Map pObj;
  const OnBoardingPage({super.key, required this.pObj});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double heroHeight = (constraints.maxHeight - 190).clamp(240, 460);
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: FixitSpace.gutter,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(FixitRadius.xl),
                  child: SizedBox(
                    height: heroHeight,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: pObj['gradient'] as LinearGradient,
                          ),
                        ),
                        const FixitDotGrid(spacing: 24, opacity: 0.12),
                        Center(
                          child: Icon(
                            pObj['icon'] as IconData,
                            size: 84,
                            color: Colors.white.withOpacity(0.92),
                          ),
                        ),
                        Positioned(
                          left: FixitSpace.space4,
                          right: FixitSpace.space4,
                          bottom: FixitSpace.space4,
                          child: FixitGlass(
                            strong: true,
                            radius: FixitRadius.lg,
                            blur: 18,
                            padding: const EdgeInsets.all(FixitSpace.space3),
                            child: Row(
                              children: [
                                FixitIconTile.brand(
                                  icon: pObj['captionIcon'] as IconData,
                                  size: 46,
                                  radius: FixitRadius.md,
                                ),
                                const SizedBox(width: FixitSpace.space3),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        pObj['captionTitle'].toString(),
                                        style: FixitType.titleM,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        pObj['captionBody'].toString(),
                                        style: FixitType.small,
                                      ),
                                    ],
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
                padding: const EdgeInsets.fromLTRB(
                  FixitSpace.gutter,
                  FixitSpace.space6,
                  FixitSpace.gutter,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pObj['title'].toString(),
                      style: FixitType.display.copyWith(fontSize: 30),
                    ),
                    const SizedBox(height: FixitSpace.space3),
                    Text(
                      pObj['subtitle'].toString(),
                      style: FixitType.body.copyWith(
                        color: FixitColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
