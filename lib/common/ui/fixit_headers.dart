import 'package:fixit/common/ui/fixit_surfaces.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The brand mark: the roof-and-post icon from `assets/img/Fixit_logo.png`,
/// the same geometry as the launcher icon and the splash.
///
/// On a brand surface it sits in a white tile so the brand blue keeps its
/// contrast; on white it is drawn on its own.
class FixitMark extends StatelessWidget {
  final double size;
  final bool tile;
  final double radius;

  const FixitMark({
    super.key,
    this.size = 28,
    this.tile = true,
    this.radius = FixitRadius.sm,
  });

  @override
  Widget build(BuildContext context) {
    final Widget mark = Image.asset(
      'assets/img/Fixit_logo.png',
      width: size * (tile ? 0.58 : 1),
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, __, ___) => Icon(
        Icons.roofing_rounded,
        size: size * 0.6,
        color: FixitColors.brand,
      ),
    );

    if (!tile) return mark;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: mark,
    );
  }
}

/// The wordmark chip that sits in the top left of the brand header.
class FixitBrandChip extends StatelessWidget {
  final VoidCallback? onTap;

  const FixitBrandChip({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: FixitGlass(
        radius: FixitRadius.md,
        padding: const EdgeInsets.fromLTRB(5, 5, FixitSpace.space3, 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FixitMark(size: 26),
            const SizedBox(width: 7),
            Text(
              'Fixit',
              style: FixitType.titleM.copyWith(
                color: Colors.white,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Header for a screen that is pushed on top of another one: a white back chip
/// and a 24px title, with optional trailing content.
class FixitPageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  const FixitPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onBack,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(
      FixitSpace.gutter,
      FixitSpace.space2,
      FixitSpace.gutter,
      FixitSpace.space4,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (onBack != null) ...[
                _BackChip(onTap: onBack!),
                const SizedBox(width: FixitSpace.space3),
              ],
              Expanded(child: Text(title, style: FixitType.titleXl)),
              if (trailing != null) trailing!,
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: FixitSpace.space3),
            Text(subtitle!, style: FixitType.bodySecondary),
          ],
        ],
      ),
    );
  }
}

class _BackChip extends StatelessWidget {
  final VoidCallback onTap;
  const _BackChip({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FixitColors.surface,
      borderRadius: BorderRadius.circular(FixitRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FixitRadius.lg),
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(FixitRadius.lg),
            border: Border.all(color: FixitColors.border),
            boxShadow: FixitElevation.cards,
          ),
          child: const Icon(
            Icons.chevron_left_rounded,
            size: 24,
            color: FixitColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

/// "Welcome back / Melbin" as it appears on the brand header.
class FixitGreeting extends StatelessWidget {
  final String? name;
  final String lead;
  final CrossAxisAlignment alignment;

  const FixitGreeting({
    super.key,
    this.name,
    this.lead = 'Welcome back',
    this.alignment = CrossAxisAlignment.end,
  });

  @override
  Widget build(BuildContext context) {
    final String display =
        (name ?? '').trim().isEmpty ? '' : name!.trim().split(RegExp(r'\s+')).first;
    return Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          lead,
          style: FixitType.small.copyWith(
            color: FixitColors.onBrandMuted,
            fontSize: 13,
          ),
        ),
        if (display.isNotEmpty)
          Text(
            display,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FixitType.titleM.copyWith(
              fontSize: 19,
              color: Colors.white,
            ),
          ),
      ],
    );
  }
}
