import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';

class StudentsTopBar extends StatelessWidget {
  const StudentsTopBar({required this.location, required this.loaded, required this.exportable, super.key});

  final ClassLocation location;
  final bool loaded;
  final bool exportable;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      VxRoundIconButton(
        icon: VxIcons.back,
        style: VxRoundIconStyle.onBlue,
        size: VxSpacing.tapTarget + 6,
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      const Spacer(),
      if (loaded)
        VxRoundIconButton(
          icon: VxIcons.download,
          style: VxRoundIconStyle.onBlue,
          size: VxSpacing.tapTarget + 6,
          tooltip: Some(t.students.export),
          enabled: exportable,
          onPressed: () => ExportPageRoute(
            yearId: location.year.value,
            classId: location.schoolClass.value,
          ).push<void>(context),
        ),
    ],
  );
}
