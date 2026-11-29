import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxSearchField extends StatelessWidget {
  const VxSearchField({required this.hint, this.onChanged = const None(), super.key});

  final String hint;
  final Option<ValueChanged<String>> onChanged;

  @override
  Widget build(BuildContext context) => TextField(
    onChanged: onChanged.toNullable(),
    textInputAction: TextInputAction.search,
    style: VxTextStyles.body.copyWith(color: VxColors.ink),
    decoration: InputDecoration(
      hintText: hint,
      prefixIcon: const Icon(VxIcons.search, size: 18),
    ),
  );
}
