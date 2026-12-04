import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/presentation/widgets/students_add_button.dart';

class StudentsEmptyActions extends StatelessWidget {
  const StudentsEmptyActions({required this.location, super.key});

  final ClassLocation location;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      VxActionBar(
        title: t.students.importList,
        subtitle: Some(t.students.importHint),
        icon: VxIcons.importList,
        onPressed: () => RosterImportPageRoute(
          yearId: location.year.value,
          classId: location.schoolClass.value,
        ).push<void>(context),
      ),
      const SizedBox(height: VxSpacing.fieldGap),
      const SizedBox(height: VxSpacing.buttonHeight, child: StudentsAddButton()),
    ],
  );
}
