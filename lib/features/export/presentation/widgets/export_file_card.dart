import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/presentation/exported_file.dart';
import 'package:voxo/features/export/presentation/widgets/export_file_badge.dart';

class ExportFileCard extends StatelessWidget {
  const ExportFileCard({required this.exported, super.key});

  final ExportedFile exported;

  String _students(int count) => switch (count) {
    1 => t.export.studentsSingle,
    _ => t.export.studentsSeveral(count: count),
  };

  String _appreciations(int count) => switch (count) {
    0 => t.export.appreciationsZero,
    1 => t.export.appreciationsSingle,
    _ => t.export.appreciationsSeveral(count: count),
  };

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: VxColors.surface, borderRadius: VxRadius.highlight),
    child: Padding(
      padding: const EdgeInsets.all(VxSpacing.medium),
      child: Row(
        children: <Widget>[
          ExportFileBadge(format: exported.format),
          const SizedBox(width: VxSpacing.medium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  exported.file.fileName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: VxTextStyles.itemTitle,
                ),
                const SizedBox(height: VxSpacing.extraSmall),
                Text(
                  t.export.fileSummary(
                    students: _students(exported.students),
                    appreciations: _appreciations(exported.appreciations),
                    format: switch (exported.format) {
                      ExportFormat.xlsx => t.export.excel,
                      ExportFormat.ods => t.export.libreOffice,
                    },
                  ),
                  style: VxTextStyles.detail.copyWith(color: VxColors.secondaryText),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
