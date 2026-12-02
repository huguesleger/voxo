import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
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
  Widget build(BuildContext context) => switch (status) {
    Some(value: AppreciationStatus.done) => const VxCheckCircle(),
    Some(value: AppreciationStatus.draft) || None() => VxRoundIconButton(
      icon: VxIcons.microphone,
      style: VxRoundIconStyle.soft,
      size: VxSpacing.tapTarget,
      tooltip: Some(dictateLabel),
      onPressed: onDictate,
    ),
  };
}
