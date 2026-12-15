import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatefulWidget {
  final Function(String?) onSearchChanged;
  final String hint;
  final TextEditingController controller;
  final VoidCallback onIconPressed;
  final Icon? icon;
  const CustomSearchBar(
      {super.key,
      required this.onSearchChanged,
      required this.hint,
      required this.controller,
      required this.onIconPressed,
      this.icon});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: widget.controller,
        builder: (context, value, _) {
          return TextField(
            onChanged: (text) => widget.onSearchChanged(text),
            controller: widget.controller,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: widget.hint,
              prefixIcon: const Icon(Icons.search_rounded,
                  color: FixitColors.textMuted, size: 20),
              suffixIcon: value.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear',
                      icon: const Icon(Icons.close_rounded,
                          size: 18, color: FixitColors.textMuted),
                      onPressed: () {
                        widget.controller.clear();
                        widget.onSearchChanged('');
                        widget.onIconPressed();
                      },
                    ),
              filled: true,
              fillColor: FixitColors.surface,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
            ),
          );
        },
      ),
    );
  }
}
