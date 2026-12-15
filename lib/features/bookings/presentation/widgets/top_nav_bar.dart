import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Booking status filter shown at the top of the bookings tab.
///
/// Replaces the old AppBar tinted with a 30%-opacity blue, a 20px rounded
/// bottom corner and a horizontally scrolling row that ran past the right edge.
class TopNavBar extends StatelessWidget implements PreferredSizeWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const TopNavBar(
      {super.key, required this.selectedIndex, required this.onItemTapped});

  static const List<String> _labels = ['Pending', 'Accepted', 'Completed'];

  @override
  Size get preferredSize => const Size.fromHeight(108);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 108,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: FixitSpace.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('My bookings',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: FixitColors.canvas,
                borderRadius: BorderRadius.circular(FixitRadius.md),
                border: Border.all(color: FixitColors.border),
              ),
              child: Row(
                children: List.generate(_labels.length, (index) {
                  final bool selected = index == selectedIndex;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onItemTapped(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: selected
                              ? FixitColors.brand
                              : Colors.transparent,
                          borderRadius:
                              BorderRadius.circular(FixitRadius.sm),
                        ),
                        child: Text(
                          _labels[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? Colors.white
                                : FixitColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
