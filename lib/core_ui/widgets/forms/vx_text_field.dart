import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxTextField extends StatelessWidget {
  const VxTextField({
    required this.label,
    this.initialValue = '',
    this.hint = const None(),
    this.icon = const None(),
    this.error = const None(),
    this.onChanged = const None(),
    this.keyboardType = TextInputType.text,
    this.autofillHints = const <String>[],
    this.autocorrect = true,
    this.textCapitalization = TextCapitalization.none,
    this.minLines = 1,
    this.maxLines = 1,
    this.onBlue = false,
    super.key,
  });

  final String label;
  final String initialValue;
  final Option<String> hint;
  final Option<IconData> icon;
  final Option<String> error;
  final Option<ValueChanged<String>> onChanged;
  final TextInputType keyboardType;
  final List<String> autofillHints;
  final bool autocorrect;
  final TextCapitalization textCapitalization;
  final int minLines;
  final int maxLines;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => VxLabeledField(
    label: label,
    onBlue: onBlue,
    child: TextFormField(
      initialValue: initialValue,
      onChanged: onChanged.toNullable(),
      keyboardType: keyboardType,
      autofillHints: autofillHints,
      autocorrect: autocorrect,
      textCapitalization: textCapitalization,
      minLines: minLines,
      maxLines: maxLines,
      style: VxTextStyles.reading,
      decoration: InputDecoration(
        hintText: hint.toNullable(),
        errorText: error.toNullable(),
        prefixIcon: icon.match(() => null, (IconData icon) => Icon(icon, size: 18)),
        fillColor: onBlue ? VxColors.surface : null,
        contentPadding: onBlue
            ? const EdgeInsets.symmetric(horizontal: VxSpacing.medium, vertical: VxSpacing.medium)
            : null,
        border: onBlue ? const OutlineInputBorder(borderRadius: VxRadius.highlight, borderSide: BorderSide.none) : null,
        enabledBorder: onBlue
            ? const OutlineInputBorder(borderRadius: VxRadius.highlight, borderSide: BorderSide.none)
            : null,
        focusedBorder: onBlue
            ? const OutlineInputBorder(
                borderRadius: VxRadius.highlight,
                borderSide: BorderSide(color: VxColors.mint, width: 2),
              )
            : null,
      ),
    ),
  );
}
