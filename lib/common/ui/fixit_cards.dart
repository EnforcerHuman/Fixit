import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Cards, list rows and the grouped list that profile and settings use.

/// The standard surface: white, 16 radius, 1px border, the softest shadow.
class FixitCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final Color? color;
  final Gradient? gradient;
  final BorderSide? side;
  final List<BoxShadow>? shadow;
  final Clip clipBehavior;

  const FixitCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(FixitSpace.space4),
    this.radius = FixitRadius.lg,
    this.onTap,
    this.color,
    this.gradient,
    this.side,
    this.shadow,
    this.clipBehavior = Clip.antiAlias,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius br = BorderRadius.circular(radius);
    final Widget content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? FixitColors.surface) : null,
        gradient: gradient,
        borderRadius: br,
        border: Border.all(color: side?.color ?? FixitColors.border),
        boxShadow: shadow ?? FixitElevation.cards,
      ),
      child: child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: br,
        child: content,
      ),
    );
  }
}

/// A card that floats above the canvas (the next visit card, a selected row).
class FixitFloatingCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const FixitFloatingCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(FixitSpace.space4),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      padding: padding,
      onTap: onTap,
      shadow: FixitElevation.floating,
      radius: FixitRadius.xl,
      child: child,
    );
  }
}

/// One row of a grouped list: icon tile, title, subtitle, chevron.
class FixitListRow extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final bool danger;
  final Widget? trailing;
  final Widget? iconOverride;

  const FixitListRow({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    this.onTap,
    this.danger = false,
    this.trailing,
    this.iconOverride,
  });

  @override
  Widget build(BuildContext context) {
    final Color titleColor =
        danger ? FixitColors.danger : FixitColors.textPrimary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FixitSpace.space4,
            vertical: FixitSpace.space3,
          ),
          child: Row(
            children: [
              iconOverride ??
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: danger
                          ? FixitColors.dangerSoft
                          : FixitColors.brandSoft,
                      borderRadius: BorderRadius.circular(FixitRadius.md),
                    ),
                    child: Icon(
                      icon,
                      size: 21,
                      color: danger ? FixitColors.danger : FixitColors.brand,
                    ),
                  ),
              const SizedBox(width: FixitSpace.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: FixitType.titleM.copyWith(
                        fontSize: 16,
                        color: titleColor,
                      ),
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: FixitType.small.copyWith(
                          color: FixitColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              trailing ??
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: FixitColors.textMuted,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A group of [FixitListRow]s inside one card, divided by hairlines that start
/// after the icon column.
class FixitListGroup extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  final EdgeInsetsGeometry margin;

  const FixitListGroup({
    super.key,
    this.title,
    required this.children,
    this.margin = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(
                left: FixitSpace.space1,
                bottom: FixitSpace.space2,
              ),
              child: Text(title!.toUpperCase(), style: FixitType.overline),
            ),
          Container(
            decoration: BoxDecoration(
              color: FixitColors.surface,
              borderRadius: BorderRadius.circular(FixitRadius.lg),
              border: Border.all(color: FixitColors.border),
              boxShadow: FixitElevation.cards,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (int i = 0; i < children.length; i++) ...[
                  if (i > 0)
                    const Divider(height: 1, indent: 72, endIndent: 0),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Section heading with an optional inline action on the right: "Top pros near
/// you" + "View all".
class FixitSectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;

  const FixitSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.padding = const EdgeInsets.fromLTRB(
      FixitSpace.gutter,
      FixitSpace.space5,
      FixitSpace.gutter,
      FixitSpace.space3,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: Text(title, style: FixitType.titleL)),
          if (actionLabel != null)
            FixitSectionAction(label: actionLabel!, onPressed: onAction),
        ],
      ),
    );
  }
}

/// The "View all" style jump, kept separate so the header can reuse it.
class FixitSectionAction extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const FixitSectionAction({
    super.key,
    required this.label,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(FixitRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FixitSpace.space1,
            vertical: FixitSpace.space1,
          ),
          child: Text(
            label,
            style: FixitType.bodyStrong.copyWith(
              fontSize: 13.5,
              color: FixitColors.brand,
            ),
          ),
        ),
      ),
    );
  }
}
