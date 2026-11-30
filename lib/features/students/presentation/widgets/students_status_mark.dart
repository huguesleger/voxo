import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';

class StudentsStatusMark extends StatelessWidget {
  const StudentsStatusMark({
    required this.status,
    required this.dictateLabel,
    required this.onDictate,
    super.key,
  });

  final Option<AppreciationStatus> status;
  final String dictateLabel;
  final VoidCallback onDictate;

  @override
  Widget build(BuildContext context) => status.match(
    () => VxRoundIconButton(icon: VxIcons.microphone, tooltip: Some(dictateLabel), onPressed: onDictate),
    (AppreciationStatus status) => switch (status) {
      AppreciationStatus.done => const VxCheckCircle(),
      AppreciationStatus.draft => VxTag(label: t.students.draftTag, tone: VxTone.blue),
    },
  );
}
