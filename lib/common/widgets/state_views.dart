import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Shared list states so every screen answers the same three questions the same
/// way: what is loading, what is empty, and what failed.
class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateView({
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
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: FixitColors.brandSoft,
                borderRadius: BorderRadius.circular(FixitRadius.xl),
              ),
              child: Icon(icon, size: 32, color: FixitColors.brand),
            ),
            const SizedBox(height: FixitSpace.md),
            Text(title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 13.5, height: 1.4, color: FixitColors.textSecondary),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: FixitSpace.lg),
              SizedBox(
                width: 200,
                child: OutlinedButton(
                  onPressed: onAction,
                  child: Text(actionLabel!),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ErrorStateView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorStateView({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: FixitColors.dangerSoft,
                borderRadius: BorderRadius.circular(FixitRadius.xl),
              ),
              child: const Icon(Icons.cloud_off_rounded,
                  size: 32, color: FixitColors.danger),
            ),
            const SizedBox(height: FixitSpace.md),
            Text('Something went wrong',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 13, color: FixitColors.textSecondary),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: FixitSpace.lg),
              SizedBox(
                width: 200,
                child: OutlinedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Try again'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Skeleton rows shown while a booking list loads, instead of a bare spinner.
class SkeletonList extends StatelessWidget {
  final int count;
  final double height;
  const SkeletonList({super.key, this.count = 4, this.height = 132});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(FixitSpace.md),
      itemCount: count,
      itemBuilder: (context, index) => Container(
        height: height,
        margin: const EdgeInsets.only(bottom: FixitSpace.md),
        decoration: BoxDecoration(
          color: FixitColors.surface,
          borderRadius: BorderRadius.circular(FixitRadius.lg),
          border: Border.all(color: FixitColors.border),
        ),
      ),
    );
  }
}
