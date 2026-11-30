import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';

class ExportFormatChoice extends StatelessWidget {
  const ExportFormatChoice({required this.selected, super.key});

  final ExportFormat selected;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      for (final (int index, ExportFormat format) in ExportFormat.values.indexed) ...<Widget>[
        if (index > 0) const SizedBox(width: VxSpacing.small),
        Expanded(
          child: VxOptionCard(
            title: switch (format) {
              ExportFormat.xlsx => t.export.excel,
              ExportFormat.ods => t.export.libreOffice,
            },
            subtitle: Some('.${format.extension}'),
            icon: const Some(VxIcons.spreadsheet),
            selected: format == selected,
            onSelected: () => context.read<ExportCubit>().chooseFormat(format),
          ),
        ),
      ],
    ],
  );
}
