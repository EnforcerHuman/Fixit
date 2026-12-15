import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// "Continue with Google".
///
/// Outlined rather than filled, so it reads as the second way in rather than
/// competing with the primary button.
class GoogleButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool busy;

  const GoogleButton({super.key, required this.onTap, this.busy = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: Material(
        color: FixitColors.surface,
        borderRadius: BorderRadius.circular(FixitRadius.md),
        child: InkWell(
          onTap: busy ? null : onTap,
          borderRadius: BorderRadius.circular(FixitRadius.md),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(FixitRadius.md),
              border: Border.all(color: FixitColors.border),
            ),
            alignment: Alignment.center,
            child: busy
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: FixitSpace.space3),
                      Text(
                        'Signing in',
                        style: FixitType.bodyStrong.copyWith(fontSize: 15),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/img/Google_logo.png',
                        height: 20,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.g_mobiledata_rounded,
                          size: 24,
                          color: FixitColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: FixitSpace.space3),
                      Text(
                        'Continue with Google',
                        style: FixitType.bodyStrong.copyWith(fontSize: 16),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
