import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// One destination in the bottom navigation.
class FixitNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const FixitNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

/// The floating navigation bar.
///
/// Four destinations only: Home, City, Bookings and Messages. Profile is
/// reached from the avatar in the header, not from this bar, so the bar stays a
/// row of four rather than a cramped five.
class FixitBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final List<FixitNavItem> items;

  const FixitBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    this.items = const [
      FixitNavItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        label: 'Home',
      ),
      FixitNavItem(
        icon: Icons.grid_view_outlined,
        activeIcon: Icons.grid_view_rounded,
        label: 'City',
      ),
      FixitNavItem(
        icon: Icons.calendar_today_outlined,
        activeIcon: Icons.calendar_today_rounded,
        label: 'Bookings',
      ),
      FixitNavItem(
        icon: Icons.chat_bubble_outline_rounded,
        activeIcon: Icons.chat_bubble_rounded,
        label: 'Messages',
      ),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(
        FixitSpace.gutter,
        0,
        FixitSpace.gutter,
        FixitSpace.space3,
      ),
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          color: FixitColors.surface,
          borderRadius: BorderRadius.circular(FixitRadius.nav),
          border: Border.all(color: FixitColors.border),
          boxShadow: FixitElevation.floating,
        ),
        child: Row(
          children: [
            for (int i = 0; i < items.length; i++)
              Expanded(
                child: _NavButton(
                  item: items[i],
                  selected: i == selectedIndex,
                  onTap: () => onSelected(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final FixitNavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FixitRadius.nav),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: FixitMotion.base,
              curve: FixitMotion.standard,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: selected ? FixitColors.brandSoft : Colors.transparent,
                borderRadius: BorderRadius.circular(FixitRadius.pill),
              ),
              child: Icon(
                selected ? item.activeIcon : item.icon,
                size: 22,
                color: selected ? FixitColors.brand : FixitColors.textMuted,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: TextStyle(
                fontFamily: FixitType.family,
                fontSize: 11.5,
                height: 1.1,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? FixitColors.brand : FixitColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
