import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class StudentsAccommodationTags extends StatelessWidget {
  const StudentsAccommodationTags({required this.codes, super.key});

  final List<String> codes;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: VxSpacing.extraSmall,
    children: <Widget>[for (final String code in codes) VxTag(label: code, tone: VxTone.blue)],
  );
}
