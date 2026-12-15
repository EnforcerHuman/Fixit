import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Initials in a circle. The same widget covers the avatar on home, the one on
/// city and the one on profile, so a name always produces the same monogram.
class FixitAvatar extends StatelessWidget {
  final String name;
  final double size;
  final bool onBrand;
  final VoidCallback? onTap;
  final bool showRing;
  final String? imageUrl;

  const FixitAvatar({
    super.key,
    required this.name,
    this.size = 44,
    this.onBrand = false,
    this.onTap,
    this.showRing = false,
    this.imageUrl,
  });

  static String initialsOf(String name) {
    final List<String> parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.characters.first.toUpperCase();
    }
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasImage = (imageUrl ?? '').trim().isNotEmpty;
    final Widget inner = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: onBrand ? FixitColors.glassFill : FixitColors.brand,
        gradient: onBrand ? null : FixitColors.tileGradient,
        shape: BoxShape.circle,
        border: showRing
            ? Border.all(
                color: onBrand
                    ? FixitColors.glassBorder
                    : FixitColors.surface,
                width: 2,
              )
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: hasImage
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              width: size,
              height: size,
              errorBuilder: (_, __, ___) => _initials(),
            )
          : _initials(),
    );

    if (onTap == null) return inner;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: inner,
    );
  }

  Widget _initials() {
    return Text(
      initialsOf(name),
      style: TextStyle(
        fontFamily: FixitType.family,
        fontSize: size * 0.38,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: Colors.white,
      ),
    );
  }
}
