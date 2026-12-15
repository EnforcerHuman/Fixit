import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: FixitColors.border, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: FixitSpace.space3),
          child: Text(
            'or',
            style: FixitType.small.copyWith(
              fontSize: 13,
              color: FixitColors.textMuted,
            ),
          ),
        ),
        const Expanded(child: Divider(color: FixitColors.border, height: 1)),
      ],
    );
  }
}
