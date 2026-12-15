import 'package:fixit/common/ui/fixit_buttons.dart';
import 'package:fixit/common/ui/fixit_surfaces.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// The three list states, identical everywhere: what is loading, what is empty,
/// and what failed.

/// Empty: an icon in a soft tile, a short title, one sentence, one way forward.
class FixitEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const FixitEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(FixitSpace.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FixitIconTile.soft(icon: icon, size: 64, radius: FixitRadius.lg),
            const SizedBox(height: FixitSpace.space4),
            Text(title, textAlign: TextAlign.center, style: FixitType.titleM),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: FixitType.bodySecondary.copyWith(fontSize: 14),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: FixitSpace.space5),
              SizedBox(
                width: 200,
                child: FixitButton.secondary(
                  actionLabel!,
                  onPressed: onAction,
                  size: FixitButtonSize.medium,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Error: says what failed and offers the retry.
class FixitErrorState extends StatelessWidget {
  final String message;
  final String title;
  final VoidCallback? onRetry;

  const FixitErrorState({
    super.key,
    required this.message,
    this.title = 'Something went wrong',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(FixitSpace.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FixitIconTile(
              icon: Icons.cloud_off_rounded,
              size: 64,
              background: FixitColors.dangerSoft,
              foreground: FixitColors.danger,
              radius: FixitRadius.lg,
            ),
            const SizedBox(height: FixitSpace.space4),
            Text(title, textAlign: TextAlign.center, style: FixitType.titleM),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: FixitType.bodySecondary.copyWith(fontSize: 14),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: FixitSpace.space5),
              SizedBox(
                width: 200,
                child: FixitButton.secondary(
                  'Try again',
                  onPressed: onRetry,
                  icon: Icons.refresh_rounded,
                  size: FixitButtonSize.medium,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Loading: a quiet spinner with a label, used where a skeleton would be noise.
class FixitLoadingState extends StatelessWidget {
  final String? label;
  final EdgeInsetsGeometry padding;

  const FixitLoadingState({
    super.key,
    this.label,
    this.padding = const EdgeInsets.all(FixitSpace.space8),
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.2),
            ),
            if (label != null) ...[
              const SizedBox(height: FixitSpace.space3),
              Text(label!, style: FixitType.small),
            ],
          ],
        ),
      ),
    );
  }
}

/// A single skeleton block that breathes, used while a card or a rail loads.
class FixitSkeleton extends StatefulWidget {
  final double? width;
  final double height;
  final double radius;

  const FixitSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.radius = FixitRadius.sm,
  });

  @override
  State<FixitSkeleton> createState() => _FixitSkeletonState();
}

class _FixitSkeletonState extends State<FixitSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Color.lerp(
            const Color(0xFFEDF1F7),
            const Color(0xFFF7F9FC),
            _controller.value,
          ),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}

/// A rail of skeleton cards, matching the height of the real rail it replaces.
class FixitSkeletonRail extends StatelessWidget {
  final double height;
  final double width;
  final int count;
  final EdgeInsetsGeometry padding;

  const FixitSkeletonRail({
    super.key,
    this.height = 132,
    this.width = 132,
    this.count = 3,
    this.padding = const EdgeInsets.symmetric(horizontal: FixitSpace.gutter),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(width: FixitSpace.space3),
        itemBuilder: (_, __) => FixitSkeleton(
          width: width,
          height: height,
          radius: FixitRadius.lg,
        ),
      ),
    );
  }
}

/// The loading dialog used while an auth step is in flight.
class FixitBusyOverlay extends StatelessWidget {
  final String message;

  const FixitBusyOverlay({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FixitSpace.space5,
          vertical: FixitSpace.space4,
        ),
        decoration: BoxDecoration(
          color: FixitColors.surface,
          borderRadius: BorderRadius.circular(FixitRadius.lg),
          boxShadow: FixitElevation.sheets,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2.2),
            ),
            const SizedBox(width: FixitSpace.space3),
            Text(message, style: FixitType.bodyStrong),
          ],
        ),
      ),
    );
  }
}
