import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/rules/export_rules.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/export/presentation/widgets/export_class_choice.dart';
import 'package:voxo/features/export/presentation/widgets/export_format_choice.dart';
import 'package:voxo/features/export/presentation/widgets/export_preview.dart';

class ExportContent extends StatelessWidget {
  const ExportContent({required this.ready, super.key});

  final ExportReady ready;

  @override
  Widget build(BuildContext context) {
    final ClassProgress data = ready.data[ready.selected] ?? (students: const [], appreciations: const {});
    final int missing = missingCount(data.students, data.appreciations);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ...ready.failure.match(
          () => const <Widget>[],
          (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
        ),
        VxStepTitle(number: 1, title: t.export.classes),
        ExportClassChoice(ready: ready),
        const SizedBox(height: VxSpacing.medium),
        VxStepTitle(number: 2, title: t.export.format),
        ExportFormatChoice(selected: ready.format),
        const SizedBox(height: VxSpacing.large),
        VxStepTitle(
          number: 3,
          title: t.export.preview,
          trailing: switch (missing) {
            0 => const None(),
            1 => Some(t.export.missingSingle),
            _ => Some(t.export.missingSeveral(count: missing)),
          },
        ),
        ExportPreview(rows: exportRows(data.students, data.appreciations)),
      ],
    );
  }
}
