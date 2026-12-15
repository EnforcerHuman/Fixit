import 'dart:ui' show ImageFilter;

import 'package:fixit/common/ui/fixit_surfaces.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The backdrop a glass list sits on.
///
/// One soft mesh: brand navy at the top edge into a mid blue and a faint teal
/// low down, three radial washes so it never reads as a flat band, and the dot
/// grid the hero uses at very low opacity. It is fixed: the list scrolls over
/// it, the backdrop does not move.
class FixitMeshBackdrop extends StatelessWidget {
  const FixitMeshBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  FixitColors.brandDeep,
                  FixitColors.brandInk,
                  FixitColors.brand,
                  Color(0xFF8FBECB),
                  Color(0xFFDDEDEA),
                ],
                stops: [0.0, 0.18, 0.42, 0.72, 1.0],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.9, -0.8),
                radius: 1.1,
                colors: [
                  Colors.white.withOpacity(0.18),
                  Colors.white.withOpacity(0),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-0.9, 0.1),
                radius: 1.0,
                colors: [
                  FixitColors.brand400.withOpacity(0.20),
                  FixitColors.brand400.withOpacity(0),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.2, 1.0),
                radius: 1.0,
                colors: [
                  FixitColors.accent.withOpacity(0.26),
                  FixitColors.accent.withOpacity(0),
                ],
              ),
            ),
          ),
        ),
        const Positioned.fill(
          child: FixitDotGrid(spacing: 26, radius: 1.2, opacity: 0.07),
        ),
      ],
    );
  }
}

/// One row of glass in a scrolling list.
///
/// Deliberately carries no BackdropFilter: a long list of blurred cards is what
/// makes this effect stutter on a mid-range Android. The blur lives on the
/// sticky bar only; a card gets the translucent fill, the hairline edge and a
/// wide soft shadow, which is what the eye reads as glass.
class FixitGlassCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double radius;

  const FixitGlassCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(FixitSpace.space3),
    this.radius = 22,
  });

  @override
  Widget build(BuildContext context) {
    final Widget surface = Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        // Lighter at the top edge so the card catches the light, a touch
        // denser at the bottom where the backdrop is palest and the text needs
        // the fill to hold contrast.
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withOpacity(0.90),
            Colors.white.withOpacity(0.76),
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white.withOpacity(0.62), width: 1),
        boxShadow: [
          BoxShadow(
            color: FixitColors.brandDeep.withOpacity(0.14),
            blurRadius: 30,
            spreadRadius: 1,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // The top edge catches the light. It sits under the content, and it
          // is a wash rather than a border because a non-uniform Border squares
          // off the rounded corners.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: radius * 2.2,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.45),
                      Colors.white.withOpacity(0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(padding: padding, child: child),
        ],
      ),
    );

    if (onTap == null) return surface;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: surface,
      ),
    );
  }
}

/// A sticky bar that genuinely blurs what scrolls under it: a small blur with a
/// saturation boost, then a thin tint so the title keeps its contrast against
/// both the navy top of the backdrop and a white card sliding underneath.
class FixitGlassBar extends StatelessWidget {
  final Widget child;
  final double blur;
  final double tintOpacity;
  final double saturation;

  const FixitGlassBar({
    super.key,
    required this.child,
    this.blur = 22,
    this.tintOpacity = 0.36,
    this.saturation = 1.6,
  });

  @override
  Widget build(BuildContext context) {
    const List<double> saturate = <double>[
      0.213 + 0.787 * 1.6, 0.715 - 0.715 * 1.6, 0.072 - 0.072 * 1.6, 0, 0, //
      0.213 - 0.213 * 1.6, 0.715 + 0.285 * 1.6, 0.072 - 0.072 * 1.6, 0, 0, //
      0.213 - 0.213 * 1.6, 0.715 - 0.715 * 1.6, 0.072 + 0.928 * 1.6, 0, 0, //
      0, 0, 0, 1, 0, //
    ];
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.compose(
          outer: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          inner: ColorFilter.matrix(saturate),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: FixitColors.brandDeep.withOpacity(tintOpacity),
            border: Border(
              bottom: BorderSide(color: Colors.white.withOpacity(0.18)),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// A monogram in a frosted disc with a thin light ring, for a glass list.
class FixitFrostedMonogram extends StatelessWidget {
  final String name;
  final String imageUrl;
  final double size;

  const FixitFrostedMonogram({
    super.key,
    required this.name,
    this.imageUrl = '',
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imageUrl.trim().isNotEmpty;
    final String initials = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String p) => p.isNotEmpty)
        .map((String p) => p.characters.first)
        .take(2)
        .join()
        .toUpperCase();

    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.80),
            FixitColors.brand200.withOpacity(0.55),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.95), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: FixitColors.brandDeep.withOpacity(0.14),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: hasImage
          ? Image.network(
              imageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _initials(initials),
            )
          : _initials(initials),
    );
  }

  Widget _initials(String initials) => Text(
        initials.isEmpty ? '?' : initials,
        style: FixitType.bodyStrong.copyWith(
          fontSize: size * 0.34,
          color: FixitColors.brand,
          letterSpacing: 0.4,
        ),
      );
}
