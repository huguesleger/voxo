import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/students/presentation/widgets/students_edit_class_button.dart';

class StudentsTopBar extends StatelessWidget {
  const StudentsTopBar({required this.location, required this.schoolClass, required this.exportable, super.key});

  final ClassLocation location;
  final Option<SchoolClass> schoolClass;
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
      ...schoolClass.match(
        () => const <Widget>[],
        (SchoolClass schoolClass) => <Widget>[
          StudentsEditClassButton(schoolClass: schoolClass),
          const SizedBox(width: VxSpacing.small),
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
      ),
    ],
  );
}
