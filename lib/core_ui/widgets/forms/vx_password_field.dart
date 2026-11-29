import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxPasswordField extends StatefulWidget {
  const VxPasswordField({
    required this.label,
    required this.hint,
    required this.showLabel,
    required this.hideLabel,
    required this.onChanged,
    this.initialValue = '',
    this.error = const None(),
    this.autofillHints = const <String>[AutofillHints.password],
    super.key,
  });

  final String label;
  final String hint;
  final String showLabel;
  final String hideLabel;
  final ValueChanged<String> onChanged;
  final String initialValue;
  final Option<String> error;
  final List<String> autofillHints;

  @override
  State<VxPasswordField> createState() => _VxPasswordFieldState();
}

class _VxPasswordFieldState extends State<VxPasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) => VxLabeledField(
    label: widget.label,
    child: TextFormField(
      initialValue: widget.initialValue,
      obscureText: _hidden,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: widget.autofillHints,
      onChanged: widget.onChanged,
      style: VxTextStyles.reading,
      decoration: InputDecoration(
        hintText: widget.hint,
        errorText: widget.error.toNullable(),
        prefixIcon: const Icon(VxIcons.lock, size: 18),
        suffixIcon: IconButton(
          tooltip: _hidden ? widget.showLabel : widget.hideLabel,
          icon: Icon(_hidden ? VxIcons.show : VxIcons.hide, size: 18),
          onPressed: () => setState(() => _hidden = !_hidden),
        ),
      ),
    ),
  );
}
