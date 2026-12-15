import 'package:fixit/common/ui/fixit_surfaces.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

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
        padding: const EdgeInsets.symmetric(
          horizontal: FixitSpace.space3,
          vertical: 9,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.edit_rounded, size: 15, color: Colors.white),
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
