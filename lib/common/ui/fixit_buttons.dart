import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The button set. Three weights and one size scale, used everywhere:
///
/// * [FixitButton.primary] - the one action a screen exists for.
/// * [FixitButton.secondary] - a real alternative next to the primary.
/// * [FixitButton.ghost] - "View all" and other inline jumps.
/// * [FixitButton.danger] - destructive, and never the heaviest thing on a
///   screen that also offers a safe way forward.
enum FixitButtonVariant { primary, secondary, ghost, danger, onBrand }

enum FixitButtonSize { large, medium, small }

class FixitButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final FixitButtonVariant variant;
  final FixitButtonSize size;
  final IconData? icon;
  final bool loading;
  final bool expand;
  final Widget? leading;

  const FixitButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.variant = FixitButtonVariant.primary,
    this.size = FixitButtonSize.large,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.leading,
  });

  const FixitButton.secondary(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = FixitButtonSize.large,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.leading,
  })  : variant = FixitButtonVariant.secondary,
        assert(leading == null);

  const FixitButton.ghost(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = FixitButtonSize.small,
    this.icon,
    this.loading = false,
    this.expand = false,
    this.leading,
  })  : variant = FixitButtonVariant.ghost,
        assert(leading == null);

  const FixitButton.danger(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = FixitButtonSize.large,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.leading,
  })  : variant = FixitButtonVariant.danger,
        assert(leading == null);

  const FixitButton.onBrand(
    this.label, {
    super.key,
    required this.onPressed,
    this.size = FixitButtonSize.large,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.leading,
  })  : variant = FixitButtonVariant.onBrand,
        assert(leading == null);

  double get _height => switch (size) {
        FixitButtonSize.large => 56,
        FixitButtonSize.medium => 48,
        FixitButtonSize.small => 36,
      };

  double get _fontSize => switch (size) {
        FixitButtonSize.large => 16,
        FixitButtonSize.medium => 15,
        FixitButtonSize.small => 13,
      };

  EdgeInsets get _padding => switch (size) {
        FixitButtonSize.large =>
          const EdgeInsets.symmetric(horizontal: FixitSpace.space5),
        FixitButtonSize.medium =>
          const EdgeInsets.symmetric(horizontal: FixitSpace.space4),
        FixitButtonSize.small =>
          const EdgeInsets.symmetric(horizontal: FixitSpace.space3),
      };

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null || loading;
    final Color fg;
    final Color? bg;
    final BorderSide? side;
    final Gradient? gradient;
    final List<BoxShadow> shadow;

    switch (variant) {
      case FixitButtonVariant.primary:
        fg = Colors.white;
        bg = FixitColors.brand;
        side = null;
        gradient = null;
        shadow = FixitElevation.cards;
      case FixitButtonVariant.secondary:
        fg = FixitColors.textPrimary;
        bg = FixitColors.surface;
        side = const BorderSide(color: FixitColors.border);
        gradient = null;
        shadow = FixitElevation.none;
      case FixitButtonVariant.ghost:
        fg = FixitColors.brand;
        bg = Colors.transparent;
        side = null;
        gradient = null;
        shadow = FixitElevation.none;
      case FixitButtonVariant.danger:
        fg = Colors.white;
        bg = FixitColors.danger;
        side = null;
        gradient = null;
        shadow = FixitElevation.cards;
      case FixitButtonVariant.onBrand:
        fg = Colors.white;
        bg = null;
        side = const BorderSide(color: FixitColors.glassBorder);
        gradient = const LinearGradient(colors: [Color(0x40FFFFFF), Color(0x1FFFFFFF)]);
        shadow = FixitElevation.none;
    }

    final Widget content = loading
        ? SizedBox(
            width: _fontSize + 4,
            height: _fontSize + 4,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fg),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: FixitSpace.space3),
              ],
              if (icon != null) ...[
                Icon(icon, size: _fontSize + 3, color: fg),
                const SizedBox(width: FixitSpace.space2),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: FixitType.family,
                    fontSize: _fontSize,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                    color: fg,
                  ),
                ),
              ),
            ],
          );

    final Widget button = Container(
      height: _height,
      width: expand ? double.infinity : null,
      padding: _padding,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: gradient == null ? bg : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(
          size == FixitButtonSize.small ? FixitRadius.pill : FixitRadius.md,
        ),
        border: side == null ? null : Border.fromBorderSide(side),
        boxShadow: shadow,
      ),
      child: content,
    );

    return Opacity(
      opacity: disabled ? 0.55 : 1,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(
          size == FixitButtonSize.small ? FixitRadius.pill : FixitRadius.md,
        ),
        child: InkWell(
          onTap: disabled ? null : onPressed,
          borderRadius: BorderRadius.circular(
            size == FixitButtonSize.small ? FixitRadius.pill : FixitRadius.md,
          ),
          child: button,
        ),
      ),
    );
  }
}

/// An inline jump: "View all", "View profile", "Resend code". Brand colour,
/// 13-15px, with an optional arrow that never moves on its own.
class FixitTextLink extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;
  final double fontSize;

  const FixitTextLink(
    this.label, {
    super.key,
    required this.onPressed,
    this.icon,
    this.color = FixitColors.brand,
    this.fontSize = 13,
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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: FixitType.family,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 4),
                Icon(icon, size: fontSize + 3, color: color),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
