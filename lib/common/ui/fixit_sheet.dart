import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Bottom sheets, in the one shape the app uses: white, 20 radius on the top
/// corners, a grab handle, a title row and the content.
Future<T?> showFixitSheet<T>({
  required BuildContext context,
  required Widget child,
  String? title,
  String? subtitle,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    backgroundColor: Colors.transparent,
    barrierColor: FixitColors.scrim,
    builder: (BuildContext ctx) => FixitSheet(
      title: title,
      subtitle: subtitle,
      child: child,
    ),
  );
}

class FixitSheet extends StatelessWidget {
  final Widget child;
  final String? title;
  final String? subtitle;
  final EdgeInsetsGeometry padding;

  const FixitSheet({
    super.key,
    required this.child,
    this.title,
    this.subtitle,
    this.padding = const EdgeInsets.fromLTRB(
      FixitSpace.space5,
      FixitSpace.space2,
      FixitSpace.space5,
      FixitSpace.space5,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: FixitColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(FixitRadius.xl),
        ),
        boxShadow: FixitElevation.sheets,
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: FixitSpace.space3),
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: FixitColors.border,
                    borderRadius: BorderRadius.circular(FixitRadius.pill),
                  ),
                ),
              ),
              Padding(
                padding: padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null) ...[
                      const SizedBox(height: FixitSpace.space2),
                      Text(title!, style: FixitType.titleL),
                    ],
                    if (subtitle != null) ...[
                      const SizedBox(height: FixitSpace.space1),
                      Text(subtitle!, style: FixitType.bodySecondary),
                    ],
                    if (title != null || subtitle != null)
                      const SizedBox(height: FixitSpace.space4),
                    child,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
