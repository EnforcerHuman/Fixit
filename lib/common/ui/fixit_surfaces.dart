import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Surfaces the whole app sits on: the brand hero, the dot grid that sits on
/// top of it, the glass used for chrome on that hero, and the gradient tile
/// that stands in for a photo.

/// A faint dot grid. Sits on top of a gradient so a large area does not read as
/// a flat blob.
class FixitDotGrid extends StatelessWidget {
  final double spacing;
  final double radius;
  final Color color;
  final double opacity;

  const FixitDotGrid({
    super.key,
    this.spacing = 22,
    this.radius = 1.1,
    this.color = Colors.white,
    this.opacity = 0.16,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _DotGridPainter(
          spacing: spacing,
          radius: radius,
          color: color.withOpacity(opacity),
        ),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  final double spacing;
  final double radius;
  final Color color;

  _DotGridPainter({
    required this.spacing,
    required this.radius,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    for (double y = spacing / 2; y < size.height; y += spacing) {
      for (double x = spacing / 2; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotGridPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.spacing != spacing ||
      oldDelegate.radius != radius;
}

/// The brand header block: gradient, optional dot grid, optional rounded
/// bottom corners. Every screen that opens on the brand colour uses this so the
/// header height, curve and texture stay identical.
class FixitHero extends StatelessWidget {
  final Widget child;
  final Gradient gradient;
  final EdgeInsetsGeometry padding;
  final double bottomRadius;
  final bool dots;
  final double? height;

  const FixitHero({
    super.key,
    required this.child,
    this.gradient = FixitColors.heroGradient,
    this.padding = const EdgeInsets.fromLTRB(
      FixitSpace.gutter,
      FixitSpace.space3,
      FixitSpace.gutter,
      FixitSpace.space6,
    ),
    this.bottomRadius = FixitRadius.nav,
    this.dots = true,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(bottomRadius),
        ),
      ),
      child: Stack(
        children: [
          if (dots) const Positioned.fill(child: FixitDotGrid()),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

/// Frosted panel for chrome that sits on the hero: the brand chip, the floating
/// nav, a caption over a photo. Never used behind body text.
class FixitGlass extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double blur;
  final bool strong;

  const FixitGlass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(
      horizontal: FixitSpace.space3,
      vertical: FixitSpace.space2,
    ),
    this.radius = FixitRadius.md,
    this.blur = 14,
    this.strong = false,
  });

  @override
  Widget build(BuildContext context) {
    final Widget surface = DecoratedBox(
      decoration: BoxDecoration(
        color: strong ? FixitColors.glassFillStrong : FixitColors.glassFill,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: strong ? FixitColors.border : FixitColors.glassBorder,
        ),
      ),
      child: Padding(padding: padding, child: child),
    );

    if (blur <= 0) return surface;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: surface,
      ),
    );
  }
}

/// A rounded square holding one icon. The workhorse of list rows, the next
/// visit card and the trust strip.
class FixitIconTile extends StatelessWidget {
  final IconData icon;
  final double size;
  final Gradient? gradient;
  final Color? background;
  final Color? foreground;
  final double radius;
  final bool outlined;

  const FixitIconTile({
    super.key,
    required this.icon,
    this.size = 48,
    this.gradient,
    this.background,
    this.foreground,
    this.radius = FixitRadius.md,
    this.outlined = false,
  });

  /// The brand-filled variant used for the primary object on a screen.
  const FixitIconTile.brand({
    super.key,
    required this.icon,
    this.size = 56,
    this.radius = FixitRadius.md,
  })  : gradient = FixitColors.heroGradient,
        background = null,
        foreground = Colors.white,
        outlined = false;

  /// The soft variant used inside list rows.
  const FixitIconTile.soft({
    super.key,
    required this.icon,
    this.size = 48,
    this.radius = FixitRadius.md,
    this.foreground = FixitColors.brand,
  })  : gradient = null,
        background = FixitColors.brandSoft,
        outlined = false;

  @override
  Widget build(BuildContext context) {
    final Color fg = foreground ?? Colors.white;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: gradient,
        color: gradient == null ? (background ?? FixitColors.brandSoft) : null,
        borderRadius: BorderRadius.circular(radius),
        border: outlined ? Border.all(color: FixitColors.border) : null,
        boxShadow: gradient == null ? null : FixitElevation.cards,
      ),
      child: Icon(icon, size: size * 0.46, color: fg),
    );
  }
}

/// Shrinks a tappable surface slightly while it is held. One press language for
/// cards and tiles that are not Material buttons.
class FixitPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;

  const FixitPressable({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius,
  });

  @override
  State<FixitPressable> createState() => _FixitPressableState();
}

class _FixitPressableState extends State<FixitPressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onTapDown: widget.onTap == null
          ? null
          : (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      child: AnimatedScale(
        scale: _down ? FixitMotion.pressScale : 1,
        duration: FixitMotion.fast,
        curve: FixitMotion.standard,
        child: widget.child,
      ),
    );
  }
}

/// A photo tile that degrades to a gradient tile with an icon.
///
/// Firebase Storage answers 402 on this project, so most image URLs return
/// nothing. The layout is identical either way: the photo simply drops in later
/// without moving anything.
class FixitPhotoTile extends StatelessWidget {
  final String imageUrl;
  final IconData fallbackIcon;
  final double width;
  final double height;
  final double radius;
  final String? label;
  final Gradient gradient;
  final BoxFit fit;

  const FixitPhotoTile({
    super.key,
    required this.imageUrl,
    required this.fallbackIcon,
    this.width = 132,
    this.height = 132,
    this.radius = FixitRadius.lg,
    this.label,
    this.gradient = FixitColors.tileGradient,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imageUrl.trim().isNotEmpty;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _fallback(),
            if (hasImage)
              Image.network(
                imageUrl,
                fit: fit,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : const SizedBox.shrink(),
              ),
            if (label != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 20, 12, 10),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x0003213B), Color(0xB303213B)],
                    ),
                  ),
                  child: Text(
                    label!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: FixitType.titleM.copyWith(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _fallback() {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Center(
        child: Icon(
          fallbackIcon,
          size: math.min(width, height) * 0.3,
          color: Colors.white.withOpacity(0.9),
        ),
      ),
    );
  }
}

/// A soft wash panel (brand-soft to a hint of teal) used for the trust strip
/// and for empty states.
class FixitWash extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  const FixitWash({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(FixitSpace.space4),
    this.radius = FixitRadius.lg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: FixitColors.auroraGradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: FixitColors.border),
      ),
      child: child,
    );
  }
}
