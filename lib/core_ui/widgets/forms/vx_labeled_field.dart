import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxLabeledField extends StatelessWidget {
  const VxLabeledField({required this.label, required this.child, this.onBlue = false, super.key});

  final String label;
  final Widget child;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Text(label, style: VxTextStyles.caption.copyWith(color: onBlue ? VxColors.onBlue : VxColors.ink)),
      const SizedBox(height: VxSpacing.small),
      child,
    ],
  );
}
