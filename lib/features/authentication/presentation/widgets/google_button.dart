import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

class GoogleButton extends StatelessWidget {
  final VoidCallback onTap;
  const GoogleButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Was a filled brand-blue pill competing with the primary Sign in button.
    // Secondary auth providers read better as an outlined action.
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        child: Row(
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
            const SizedBox(width: 10),
            const Text('Continue with Google'),
          ],
        ),
      ),
    );
  }
}
