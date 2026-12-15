import 'package:fixit/common/onboarding/onboarding.dart';
import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// First screen after the splash when nobody is signed in.
///
/// There is no render for this one in the approved set, so it is built from the
/// same parts as the splash: the brand gradient, the mark and one way forward.
class StartingScreen extends StatelessWidget {
  const StartingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: FixitColors.deepGradient),
        child: Stack(
          children: [
            const Positioned.fill(
              child: FixitDotGrid(spacing: 26, opacity: 0.14),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: FixitSpace.space6,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    const FixitMark(size: 88, radius: 24),
                    const SizedBox(height: FixitSpace.space6),
                    Text(
                      'Fixit',
                      style: FixitType.display.copyWith(
                        fontSize: 40,
                        letterSpacing: -1.1,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: FixitSpace.space2),
                    Text(
                      'Vetted pros for the jobs you keep putting off. Pick a slot, '
                      'see the hourly rate, and chat with your pro once they '
                      'accept.',
                      style: FixitType.body.copyWith(
                        fontSize: 16,
                        height: 1.5,
                        color: FixitColors.onBrandMuted,
                      ),
                    ),
                    const SizedBox(height: FixitSpace.space8),
                    FixitButton(
                      'Get started',
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnBoardingScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: FixitSpace.space6),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
