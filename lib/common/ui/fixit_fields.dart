import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// The input set: a labelled field, a search field and the six-box OTP entry.
///
/// Every field takes the same shell (white, 1px border, 12 radius, 56 tall) so a
/// form reads as one column rather than a pile of one-off boxes.

/// A labelled text field.
///
/// The label sits above the box, which is what the approved design uses on
/// every form. Validation, controllers and keyboards are passed straight
/// through to [TextFormField], so callers keep whatever behaviour they had.
class FixitField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final bool obscure;
  final bool showVisibilityToggle;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final bool enabled;
  final Widget? suffix;
  final Iterable<String>? autofillHints;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final int maxLines;

  const FixitField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.obscure = false,
    this.showVisibilityToggle = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.enabled = true,
    this.suffix,
    this.autofillHints,
    this.maxLength,
    this.inputFormatters,
    this.autofocus = false,
    this.maxLines = 1,
  });

  @override
  State<FixitField> createState() => _FixitFieldState();
}

class _FixitFieldState extends State<FixitField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: FixitType.bodyStrong.copyWith(
            fontSize: 14,
            color: FixitColors.textSecondary,
          ),
        ),
        const SizedBox(height: FixitSpace.space2),
        TextFormField(
          controller: widget.controller,
          obscureText: _hidden,
          enabled: widget.enabled,
          autofocus: widget.autofocus,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          validator: widget.validator,
          autofillHints: widget.autofillHints,
          maxLength: widget.maxLength,
          inputFormatters: widget.inputFormatters,
          maxLines: widget.maxLines,
          style: FixitType.body,
          cursorColor: FixitColors.brand,
          decoration: InputDecoration(
            hintText: widget.hint,
            counterText: '',
            prefixIcon: widget.icon == null
                ? null
                : Icon(widget.icon, size: 20, color: FixitColors.textMuted),
            suffixIcon: widget.suffix ??
                (widget.showVisibilityToggle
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
                    : null),
          ),
        ),
      ],
    );
  }
}

/// The search control on home and on the service listing.
///
/// Two shapes: the hero one sits on the brand gradient and carries an action
/// button on the right; the plain one is for white surfaces.
class FixitSearchField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final Widget? action;
  final bool onBrand;
  final bool autofocus;

  const FixitSearchField({
    super.key,
    required this.controller,
    required this.hint,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.action,
    this.onBrand = false,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: onBrand ? FixitColors.glassFillStrong : FixitColors.surface,
        borderRadius: BorderRadius.circular(FixitRadius.pill),
        border: Border.all(
          color: onBrand ? FixitColors.glassBorder : FixitColors.border,
        ),
        boxShadow: onBrand ? FixitElevation.chrome : FixitElevation.cards,
      ),
      child: Row(
        children: [
          const SizedBox(width: FixitSpace.space4),
          Icon(
            Icons.search_rounded,
            size: 22,
            color: onBrand ? FixitColors.brand : FixitColors.textMuted,
          ),
          const SizedBox(width: FixitSpace.space3),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onTap: onTap,
              readOnly: readOnly,
              autofocus: autofocus,
              textInputAction: TextInputAction.search,
              style: FixitType.body.copyWith(fontSize: 16),
              cursorColor: FixitColors.brand,
              decoration: InputDecoration(
                hintText: hint,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintStyle: FixitType.body.copyWith(
                  fontSize: 16,
                  color: FixitColors.textMuted,
                ),
              ),
            ),
          ),
          if (action != null) ...[
            action!,
            const SizedBox(width: FixitSpace.space2),
          ] else
            const SizedBox(width: FixitSpace.space4),
        ],
      ),
    );
  }
}

/// Six boxes for the OTP code, one per digit, with the active box carrying the
/// brand border. Backspace moves back, paste fills the row.
class FixitOtpInput extends StatefulWidget {
  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onCompleted;

  const FixitOtpInput({
    super.key,
    required this.controller,
    this.length = 6,
    this.onCompleted,
  });

  @override
  State<FixitOtpInput> createState() => _FixitOtpInputState();
}

class _FixitOtpInputState extends State<FixitOtpInput> {
  final FocusNode _focusNode = FocusNode();
  late final List<TextEditingController> _boxes = List.generate(
    widget.length,
    (_) => TextEditingController(),
  );

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    for (final TextEditingController c in _boxes) {
      c.dispose();
    }
    super.dispose();
  }

  String get _value => _boxes.map((c) => c.text).join();

  void _sync() {
    widget.controller.text = _value;
    if (_value.length == widget.length) {
      widget.onCompleted?.call(_value);
    }
    setState(() {});
  }

  void _onChanged(int index, String text) {
    if (text.length > 1) {
      // Pasted or autofilled: spread the digits across the remaining boxes.
      final String digits = text.replaceAll(RegExp(r'[^0-9]'), '');
      for (int i = 0; i < widget.length; i++) {
        _boxes[i].text = i < digits.length ? digits[i] : '';
      }
      _focusNode.unfocus();
      _sync();
      return;
    }
    if (text.isNotEmpty && index < widget.length - 1) {
      FocusScope.of(context).nextFocus();
    }
    _sync();
  }

  @override
  Widget build(BuildContext context) {
    final bool active = _focusNode.hasFocus;
    return LayoutBuilder(
      builder: (context, constraints) {
        final double gap = FixitSpace.space2;
        final double boxWidth =
            ((constraints.maxWidth - gap * (widget.length - 1)) / widget.length)
                .clamp(36.0, 72.0);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (int i = 0; i < widget.length; i++)
              SizedBox(
                width: boxWidth,
                height: 64,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: FixitColors.surface,
                    borderRadius: BorderRadius.circular(FixitRadius.md),
                    border: Border.all(
                      color: _boxes[i].text.isNotEmpty || (active && i == 0)
                          ? FixitColors.brand
                          : FixitColors.border,
                      width: _boxes[i].text.isNotEmpty ? 1.4 : 1,
                    ),
                  ),
                  child: TextField(
                    controller: _boxes[i],
                    focusNode: i == 0 ? _focusNode : null,
                    onChanged: (t) => _onChanged(i, t),
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: FixitType.titleXl.copyWith(fontSize: 22),
                    cursorColor: FixitColors.brand,
                    decoration: const InputDecoration(
                      counterText: '',
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
