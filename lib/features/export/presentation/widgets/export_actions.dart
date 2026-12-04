import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/rules/export_rules.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/export/presentation/exported_file.dart';
import 'package:voxo/features/export/presentation/period_code.dart';

class ExportActions extends StatelessWidget {
  const ExportActions({required this.ready, super.key});

  final ExportReady ready;

  @override
  Widget build(BuildContext context) {
    final ExportCubit cubit = context.read<ExportCubit>();
    final String period = periodCode(ready.year.activePeriod);
    final String className = ready.classes.firstWhere((SchoolClass c) => c.id == ready.selected).name;
    final ExportHeaders headers = (
      lastName: t.export.lastName,
      firstName: t.export.firstName,
      appreciation: t.export.appreciation,
    );
    void open(Future<Option<ExportedFile>> exporting) {
      final GoRouter router = GoRouter.of(context);
      unawaited(
        exporting.then(
          (Option<ExportedFile> exported) => exported.match(() => Future<void>.value(), (ExportedFile file) {
            final ExportFilePageRoute route = ExportFilePageRoute($extra: file);
            return router.push<void>(route.location, extra: route.$extra);
          }),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton.icon(
          onPressed: () => open(
            cubit.exportSelected(
              headers: headers,
              title: t.export.fileClass(name: compactFileName(className), period: period),
            ),
          ),
          icon: const Icon(VxIcons.download, size: 18, color: VxColors.mint),
          label: Text(t.export.exportClass(name: className, extension: ready.format.extension)),
        ),
        if (ready.classes.length > 1)
          TextButton(
            onPressed: () => open(
              cubit.exportAll(
                headers: headers,
                title: t.export.fileAll(year: ready.year.label, period: period),
              ),
            ),
            child: Text(t.export.exportAll),
          ),
      ],
    );
  }
}
