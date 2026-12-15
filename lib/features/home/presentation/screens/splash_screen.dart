import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/data/datasources/auth_local%20_data_service.dart';
import 'package:fixit/features/main_navigation/presentation/screens/main_screen.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:fixit/common/onboarding/starting_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLogged = false;

  @override
  void initState() {
    super.initState();
    _checkLoggedStatus();
  }

  Future<void> _checkLoggedStatus() async {
    isLogged = await AuthLocalDataService.getLoggedInstatus();
    if (isLogged) {
      // ignore: use_build_context_synchronously
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (ctx) => const MainScreen()),
        (route) => false,
      );
    } else {
      // ignore: use_build_context_synchronously
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (ctx) => const StartingScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashView());
  }
}

/// The splash artwork on its own, so the sign-in gate and any future use render
/// the same thing. Deep brand gradient, dot grid, the mark in a glass tile, the
/// wordmark, the promise, and three dots standing in for the first-run steps.
class SplashView extends StatelessWidget {
  final int activeDot;

  const SplashView({super.key, this.activeDot = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: FixitColors.deepGradient),
      child: Stack(
        children: [
          const Positioned.fill(child: FixitDotGrid(spacing: 26, opacity: 0.14)),
          // A soft glow behind the mark so the centre is not flat.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.05),
                  radius: 0.7,
                  colors: [
                    FixitColors.brand400.withOpacity(0.22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 5),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(36),
                    boxShadow: FixitElevation.chrome,
                  ),
                  child: const FixitMark(size: 112, radius: 30),
                ),
                const SizedBox(height: FixitSpace.space6),
                Text(
                  'Fixit',
                  style: FixitType.display.copyWith(
                    fontSize: 44,
                    height: 1.1,
                    letterSpacing: -1.2,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: FixitSpace.space2),
                Text(
                  'Home services, on time',
                  style: FixitType.body.copyWith(
                    fontSize: 17,
                    color: FixitColors.onBrandMuted,
                  ),
                ),
                const Spacer(flex: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < 3; i++)
                      AnimatedContainer(
                        duration: FixitMotion.base,
                        curve: FixitMotion.standard,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == activeDot ? 20 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: i == activeDot
                              ? Colors.white
                              : Colors.white.withOpacity(0.4),
                          borderRadius:
                              BorderRadius.circular(FixitRadius.pill),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: FixitSpace.space10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
