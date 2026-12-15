import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Status colours for a booking or a job, in one place so the same word is the
/// same colour on every screen.
enum FixitStatusTone { neutral, brand, success, warning, danger }

class FixitStatusChip extends StatelessWidget {
  final String label;
  final FixitStatusTone tone;
  final bool dot;
  final bool compact;

  const FixitStatusChip(
    this.label, {
    super.key,
    this.tone = FixitStatusTone.neutral,
    this.dot = false,
    this.compact = false,
  });

  /// Maps the status strings the app already stores onto a tone. Unknown values
  /// stay neutral rather than guessing.
  factory FixitStatusChip.fromStatus(String status, {bool compact = true}) {
    final String key = status.toLowerCase().trim();
    final FixitStatusTone tone = switch (key) {
      'pending' || 'requested' => FixitStatusTone.warning,
      'accepted' || 'confirmed' || 'completed' => FixitStatusTone.success,
      'cancelled' || 'canceled' || 'rejected' => FixitStatusTone.danger,
      _ => FixitStatusTone.neutral,
    };
    return FixitStatusChip(
      status,
      tone: tone,
      dot: true,
      compact: compact,
    );
  }

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (tone) {
      FixitStatusTone.brand => (FixitColors.brandSoft, FixitColors.brand),
      FixitStatusTone.success => (FixitColors.successSoft, FixitColors.success),
      FixitStatusTone.warning => (FixitColors.warningSoft, FixitColors.warning),
      FixitStatusTone.danger => (FixitColors.dangerSoft, FixitColors.danger),
      FixitStatusTone.neutral => (const Color(0xFFEEF1F6), FixitColors.textSecondary),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? FixitSpace.space2 + 2 : FixitSpace.space3,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(FixitRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              fontFamily: FixitType.family,
              fontSize: compact ? 11.5 : 12.5,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// Rating pill: amber wash, star, one decimal.
class FixitRatingChip extends StatelessWidget {
  final double rating;
  final bool compact;

  const FixitRatingChip(this.rating, {super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: FixitColors.amberSoft,
        borderRadius: BorderRadius.circular(FixitRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, size: 14, color: FixitColors.amber),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontFamily: FixitType.family,
              fontSize: compact ? 11.5 : 12.5,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF8A5A00),
            ),
          ),
        ],
      ),
    );
  }
}

/// A neutral pill for a name, a city or a tag: "Sreejith K", "Kakkanad".
class FixitPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color background;
  final Color foreground;

  const FixitPill(
    this.label, {
    super.key,
    this.icon,
    this.background = FixitColors.brandSoft,
    this.foreground = FixitColors.brand,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FixitSpace.space3,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(FixitRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              fontFamily: FixitType.family,
              fontSize: 12.5,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
