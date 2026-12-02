import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';

class ExportActions extends StatelessWidget {
  const ExportActions({required this.ready, super.key});

  final ExportReady ready;

  @override
  Widget build(BuildContext context) {
    final ExportCubit cubit = context.read<ExportCubit>();
    final String period = periodLabel(ready.year.activePeriod);
    final String className = ready.classes.firstWhere((SchoolClass c) => c.id == ready.selected).name;
    final ExportHeaders headers = (
      lastName: t.export.lastName,
      firstName: t.export.firstName,
      appreciation: t.export.appreciation,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton.icon(
          onPressed: () => cubit.exportSelected(
            headers: headers,
            title: t.export.fileClass(name: className, period: period),
          ),
          icon: const Icon(VxIcons.download, size: 18, color: VxColors.mint),
          label: Text(t.export.exportClass(name: className, extension: ready.format.extension)),
        ),
        if (ready.classes.length > 1)
          TextButton(
            onPressed: () => cubit.exportAll(
              headers: headers,
              title: t.export.fileAll(year: ready.year.label, period: period),
            ),
            child: Text(t.export.exportAll),
          ),
      ],
    );
  }
}
