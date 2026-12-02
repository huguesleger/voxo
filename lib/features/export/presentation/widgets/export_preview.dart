import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';

const int _previewRows = 3;

class ExportPreview extends StatelessWidget {
  const ExportPreview({required this.rows, super.key});

  final List<ExportRow> rows;

  @override
  Widget build(BuildContext context) => VxPreviewTable(
    headers: <String>[t.export.lastName, t.export.firstName, t.export.appreciation],
    emptyLabel: t.export.empty,
    flexes: const <int>[4, 3, 7],
    rows: <List<String>>[
      for (final ExportRow row in rows.take(_previewRows)) <String>[row.lastName, row.firstName, row.appreciation],
    ],
  );
}
