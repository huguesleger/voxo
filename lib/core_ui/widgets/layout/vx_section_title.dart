import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxSectionTitle extends StatelessWidget {
  const VxSectionTitle({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: VxSpacing.small),
    child: Semantics(
      header: true,
      child: Text(title, style: VxTextStyles.caption.copyWith(color: VxColors.ink)),
    ),
  );
}
