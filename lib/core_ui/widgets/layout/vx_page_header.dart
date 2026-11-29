import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxPageHeader extends StatelessWidget {
  const VxPageHeader({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: VxSpacing.large),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Semantics(header: true, child: Text(title, style: VxTextStyles.headline)),
        const SizedBox(height: VxSpacing.small),
        Text(subtitle, style: VxTextStyles.body),
      ],
    ),
  );
}
