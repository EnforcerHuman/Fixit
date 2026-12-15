// ignore: file_names
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Text field used by the auth screens.
///
/// Adds the show/hide control the password fields were missing, and keeps the
/// validation and controller behaviour exactly as before.
class TextEditingField extends StatefulWidget {
  final TextEditingController controller;
  final bool obscureText;
  final String hintText;
  final Icon? prefixIcon;
  final InputBorder border;
  final TextInputType keyboardType;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final String? Function(String?)? validation;
  const TextEditingField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIcon,
    this.border = const OutlineInputBorder(),
    this.keyboardType = TextInputType.text,
    this.hintStyle,
    this.textStyle,
    this.validation,
    this.obscureText = false,
  });

  @override
  State<TextEditingField> createState() => _TextEditingFieldState();
}

class _TextEditingFieldState extends State<TextEditingField> {
  late bool _hidden = widget.obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _hidden,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      validator: widget.validation,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: widget.hintStyle,
        prefixIcon: widget.prefixIcon,
        border: widget.border,
        suffixIcon: widget.obscureText
            ? IconButton(
                tooltip: _hidden ? 'Show password' : 'Hide password',
                icon: Icon(
                  _hidden
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                  color: FixitColors.textMuted,
                ),
                onPressed: () => setState(() => _hidden = !_hidden),
              )
            : null,
      ),
      style: widget.textStyle,
    );
  }
}
