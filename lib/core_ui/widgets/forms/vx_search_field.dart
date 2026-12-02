import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxSearchField extends StatelessWidget {
  const VxSearchField({required this.hint, this.onChanged = const None(), this.floating = false, super.key});

  final String hint;
  final Option<ValueChanged<String>> onChanged;
  final bool floating;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: floating ? VxRadius.highlight : VxRadius.field,
      boxShadow: floating ? VxShadows.floating : const <BoxShadow>[],
    ),
    child: TextField(
      onChanged: onChanged.toNullable(),
      textInputAction: TextInputAction.search,
      style: VxTextStyles.body.copyWith(color: VxColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(VxIcons.search, size: 18),
        contentPadding: floating
            ? const EdgeInsets.symmetric(horizontal: VxSpacing.medium, vertical: VxSpacing.medium)
            : null,
        border: floating
            ? const OutlineInputBorder(borderRadius: VxRadius.highlight, borderSide: BorderSide.none)
            : null,
        enabledBorder: floating
            ? const OutlineInputBorder(borderRadius: VxRadius.highlight, borderSide: BorderSide.none)
            : null,
        focusedBorder: floating
            ? const OutlineInputBorder(
                borderRadius: VxRadius.highlight,
                borderSide: BorderSide(color: VxColors.blue, width: 1.5),
              )
            : null,
      ),
    ),
  );
}
