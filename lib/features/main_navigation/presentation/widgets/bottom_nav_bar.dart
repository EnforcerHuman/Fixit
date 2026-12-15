import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:flutter/material.dart';

/// The app's bottom navigation.
///
/// Four destinations: Home, City, Bookings and Messages. Profile moved out of
/// the bar and onto the avatar in the home header, which is where the design
/// puts it, so the bar stays four wide instead of five cramped.
class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return FixitBottomNav(
      selectedIndex: selectedIndex,
      onSelected: onItemTapped,
    );
  }
}
