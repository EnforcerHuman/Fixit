import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

/// The date picker, in the app's colours. Same widget, same selection event.
// ignore: must_be_immutable
class CustomCalendar extends StatelessWidget {
  DateTime selectedDate = DateTime.now();

  /// Nothing before this day can be picked: a job cannot be booked in the past.
  final DateTime? minDate;
  final Function(DateRangePickerSelectionChangedArgs args) onDateChanged;
  CustomCalendar({super.key, required this.onDateChanged, this.minDate});

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      padding: const EdgeInsets.all(FixitSpace.space2),
      child: SfDateRangePicker(
        backgroundColor: FixitColors.surface,
        minDate: minDate,
        enablePastDates: false,
        view: DateRangePickerView.month,
        selectionMode: DateRangePickerSelectionMode.single,
        initialSelectedDate: selectedDate,
        onSelectionChanged: onDateChanged,
        monthViewSettings: DateRangePickerMonthViewSettings(
          firstDayOfWeek: 7, // Sunday
          viewHeaderStyle: DateRangePickerViewHeaderStyle(
            textStyle: FixitType.small.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: FixitColors.textSecondary,
            ),
          ),
        ),
        headerStyle: DateRangePickerHeaderStyle(
          backgroundColor: FixitColors.surface,
          textAlign: TextAlign.center,
          textStyle: FixitType.bodyStrong.copyWith(fontSize: 16),
        ),
        monthCellStyle: DateRangePickerMonthCellStyle(
          textStyle: FixitType.body.copyWith(fontSize: 13.5),
          todayTextStyle: FixitType.bodyStrong.copyWith(
            fontSize: 13.5,
            color: FixitColors.brand,
          ),
          leadingDatesTextStyle: FixitType.body.copyWith(
            fontSize: 13.5,
            color: FixitColors.textMuted,
          ),
          // Days that cannot be booked read as unavailable, not as unselected.
          disabledDatesTextStyle: FixitType.body.copyWith(
            fontSize: 13.5,
            color: FixitColors.textMuted.withOpacity(0.55),
            decoration: TextDecoration.lineThrough,
            decorationColor: FixitColors.textMuted.withOpacity(0.55),
          ),
        ),
        selectionColor: FixitColors.brand,
        todayHighlightColor: FixitColors.brand,
        selectionTextStyle: FixitType.bodyStrong.copyWith(
          fontSize: 13.5,
          color: Colors.white,
        ),
      ),
    );
  }
}
