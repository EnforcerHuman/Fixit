import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The slots a pro actually offers, taken from the working hours on their
/// record (`workingFrom` / `workingTo`, stored as 24-hour `HH:mm`).
///
/// Nothing is invented: if the record carries no usable hours, there are no
/// slots and the booking cannot be submitted with a time the pro never agreed
/// to.
class TimeSlotOptions {
  TimeSlotOptions._();

  static const Duration step = Duration(hours: 1);

  /// Parses `HH:mm`, `HH:mm:ss` or `h:mm AM/PM`. Returns null when the string
  /// is missing or not a time.
  static DateTime? parse(String? raw) {
    final String value = (raw ?? '').trim();
    if (value.isEmpty) return null;
    final List<RegExp> patterns = <RegExp>[
      RegExp(r'^(\d{1,2}):(\d{2})(?::\d{2})?$'),
      RegExp(r'^(\d{1,2}):(\d{2})\s*([AaPp][Mm])$'),
    ];
    final Match? plain = patterns[0].firstMatch(value);
    if (plain != null) {
      final int hour = int.parse(plain.group(1)!);
      final int minute = int.parse(plain.group(2)!);
      if (hour > 23 || minute > 59) return null;
      return DateTime(2000, 1, 1, hour, minute);
    }
    final Match? twelve = patterns[1].firstMatch(value);
    if (twelve != null) {
      int hour = int.parse(twelve.group(1)!) % 12;
      final int minute = int.parse(twelve.group(2)!);
      if (twelve.group(3)!.toUpperCase() == 'PM') hour += 12;
      if (minute > 59) return null;
      return DateTime(2000, 1, 1, hour, minute);
    }
    return null;
  }

  /// One-hour slots that fit entirely inside the working window.
  ///
  /// A slot only appears when the whole hour fits: with hours ending 14:54 the
  /// 2:00 PM slot would run to 3:00 PM, past the end of the pro's day, so it is
  /// not offered.
  static List<String> fromWorkingHours(String? from, String? to) {
    final DateTime? opens = parse(from);
    final DateTime? closes = parse(to);
    if (opens == null || closes == null || !closes.isAfter(opens)) {
      return const <String>[];
    }
    DateTime slot = _roundUp(opens);
    final List<String> slots = <String>[];
    while (!slot.add(step).isAfter(closes)) {
      slots.add(DateFormat.jm().format(slot));
      slot = slot.add(step);
    }
    return slots;
  }

  /// The window as a person reads it, rounded to the half hour actually
  /// offered: `08:52` to `14:54` reads "9:00 AM to 2:30 PM".
  static String describeWindow(String? from, String? to) {
    final DateTime? opens = parse(from);
    final DateTime? closes = parse(to);
    if (opens == null || closes == null) return '';
    final String start = DateFormat.jm().format(_roundUp(opens));
    final String end = DateFormat.jm().format(_roundDown(closes));
    return '$start to $end';
  }

  static DateTime _roundUp(DateTime time) {
    if (time.minute == 0 || time.minute == 30) return time;
    if (time.minute < 30) {
      return DateTime(time.year, time.month, time.day, time.hour, 30);
    }
    return DateTime(time.year, time.month, time.day, time.hour + 1);
  }

  static DateTime _roundDown(DateTime time) {
    if (time.minute == 0 || time.minute == 30) return time;
    if (time.minute > 30) {
      return DateTime(time.year, time.month, time.day, time.hour, 30);
    }
    return DateTime(time.year, time.month, time.day, time.hour);
  }
}

/// The picker itself: one chip per slot the pro offers.
class TimeSlotPicker extends StatelessWidget {
  final List<String> slots;
  final String? selected;
  final ValueChanged<String> onSelected;
  final String emptyMessage;

  const TimeSlotPicker({
    super.key,
    required this.slots,
    required this.selected,
    required this.onSelected,
    this.emptyMessage = 'This pro has not published working hours yet.',
  });

  @override
  Widget build(BuildContext context) {
    if (slots.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(FixitSpace.space3),
        decoration: BoxDecoration(
          color: FixitColors.warningSoft,
          borderRadius: BorderRadius.circular(FixitRadius.md),
          border: Border.all(color: FixitColors.warning.withOpacity(0.25)),
        ),
        child: Row(
          children: [
            const Icon(Icons.schedule_rounded,
                size: 18, color: FixitColors.warning),
            const SizedBox(width: FixitSpace.space2),
            Expanded(
              child: Text(
                emptyMessage,
                style: FixitType.small.copyWith(
                  fontSize: 13,
                  color: FixitColors.warning,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Wrap(
      spacing: FixitSpace.space2,
      runSpacing: FixitSpace.space2,
      children: slots.map((String slot) {
        final bool isSelected = slot == selected;
        return GestureDetector(
          onTap: () => onSelected(slot),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(
              horizontal: FixitSpace.space4,
              vertical: FixitSpace.space3,
            ),
            decoration: BoxDecoration(
              color: isSelected ? FixitColors.brand : FixitColors.surface,
              borderRadius: BorderRadius.circular(FixitRadius.pill),
              border: Border.all(
                color: isSelected ? FixitColors.brand : FixitColors.border,
              ),
            ),
            child: Text(
              slot,
              style: FixitType.bodyStrong.copyWith(
                fontSize: 13.5,
                color: isSelected ? Colors.white : FixitColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
