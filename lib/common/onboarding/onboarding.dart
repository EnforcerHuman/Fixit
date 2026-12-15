import 'package:fixit/Utils/onboarding_items.dart';
import 'package:fixit/common/common_widgets/onboarding_page.dart';
import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:fixit/features/authentication/presentation/screens/sign_up_screen.dart';
import 'package:fixit/theme/app_theme.dart';

import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  /// Opens on a later page. Used by the preview build for screenshots; the app
  /// always opens on the first page.
  final int initialPage;

  const OnBoardingScreen({super.key, this.initialPage = 0});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int selectPage = 0;
  late final PageController controller;



  @override
  void initState() {
    super.initState();
    selectPage = widget.initialPage;
    controller = PageController(initialPage: widget.initialPage);
    controller.addListener(() {
      final int page = controller.page?.round() ?? 0;
      if (page != selectPage) {
        setState(() => selectPage = page);
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  bool get _isLastPage => selectPage >= pageArr.length - 1;

  void _advance() {
    if (_isLastPage) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } else {
      controller.animateToPage(
        selectPage + 1,
        duration: FixitMotion.slow,
        curve: FixitMotion.standard,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                FixitSpace.gutter,
                FixitSpace.space2,
                FixitSpace.space3,
                FixitSpace.space3,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FixitBrandChipMark(),
                  FixitTextLink(
                    'Skip',
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SignUpScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pageArr.length,
                itemBuilder: (context, index) =>
                    OnBoardingPage(pObj: pageArr[index]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                FixitSpace.gutter,
                FixitSpace.space4,
                FixitSpace.gutter,
                FixitSpace.space2,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      for (int index = 0; index < pageArr.length; index++) ...[
                        AnimatedContainer(
                          duration: FixitMotion.base,
                          curve: FixitMotion.standard,
                          margin: const EdgeInsets.only(right: 6),
                          height: 6,
                          width: index == selectPage ? 28 : 6,
                          decoration: BoxDecoration(
                            color: index == selectPage
                                ? FixitColors.brand
                                : FixitColors.border,
                            borderRadius:
                                BorderRadius.circular(FixitRadius.pill),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: FixitSpace.space5),
                  FixitButton(
                    _isLastPage ? 'Get started' : 'Continue',
                    onPressed: _advance,
                  ),
                  const SizedBox(height: FixitSpace.space3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: FixitType.bodySecondary.copyWith(fontSize: 14),
                      ),
                      FixitTextLink(
                        'Sign in',
                        fontSize: 14,
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.paddingOf(context).bottom + 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The mark without the wordmark, for white surfaces.
class FixitBrandChipMark extends StatelessWidget {
  const FixitBrandChipMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const FixitMark(size: 32, tile: false),
        const SizedBox(width: FixitSpace.space2),
        Text('Fixit', style: FixitType.titleM.copyWith(fontSize: 17)),
      ],
    );
  }
}
