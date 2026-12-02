import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/presentation/widgets/students_add_button.dart';

class StudentsListActions extends StatelessWidget {
  const StudentsListActions({required this.location, super.key});

  final ClassLocation location;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: VxSpacing.small),
    child: Row(
      children: <Widget>[
        const Expanded(child: StudentsAddButton()),
        const SizedBox(width: VxSpacing.fieldGap),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => RosterImportPageRoute(
              yearId: location.year.value,
              classId: location.schoolClass.value,
            ).push<void>(context),
            icon: const Icon(VxIcons.importList, size: 16),
            label: Text(t.students.importList),
          ),
        ),
      ],
    ),
  );
}
