import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';

class ExportFormatChoice extends StatelessWidget {
  const ExportFormatChoice({required this.selected, super.key});

  final ExportFormat selected;

  @override
  Widget build(BuildContext context) => VxSegmentedChoice(
    segments: <VxSegment>[
      for (final ExportFormat format in ExportFormat.values)
        (
          icon: VxIcons.spreadsheet,
          label: switch (format) {
            ExportFormat.xlsx => t.export.excel,
            ExportFormat.ods => t.export.libreOffice,
          },
          detail: '.${format.extension}',
        ),
    ],
    selectedIndex: ExportFormat.values.indexOf(selected),
    onSelected: (int index) => context.read<ExportCubit>().chooseFormat(ExportFormat.values[index]),
  );
}
