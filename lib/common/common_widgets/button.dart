import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:flutter/material.dart';

enum RoundButtonType { bgGradient, bgSGradient, textGradient }

/// The app's original button. Kept so screens written before the design system
/// keep working; it now draws the design system's primary button so the two
/// cannot drift apart.
class RoundButton extends StatelessWidget {
  final String title;
  final RoundButtonType type;
  final VoidCallback onPressed;
  final double fontSize;
  final double elevation;
  final FontWeight fontWeight;

  const RoundButton(
      {super.key,
      required this.title,
      this.type = RoundButtonType.bgGradient,
      this.fontSize = 16,
      this.elevation = 1,
      this.fontWeight = FontWeight.w700,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final bool filled = type == RoundButtonType.bgGradient ||
        type == RoundButtonType.bgSGradient;
    if (filled) {
      return FixitButton(
        title,
        onPressed: onPressed,
        size: FixitButtonSize.medium,
      );
    }
    return FixitButton.secondary(
      title,
      onPressed: onPressed,
      size: FixitButtonSize.medium,
    );
  }
}
