import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Option, Some;
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_departure_button.dart';
import 'package:voxo/features/students/presentation/widgets/student_sheet_result.dart';

class StudentSheet extends StatefulWidget {
  const StudentSheet({required this.student, super.key});

  final Option<Student> student;

  @override
  State<StudentSheet> createState() => _StudentSheetState();
}

class _StudentSheetState extends State<StudentSheet> {
  late String _lastName = widget.student.match(() => '', (Student student) => student.lastName);
  late String _firstName = widget.student.match(() => '', (Student student) => student.firstName);
  late String _accommodations = widget.student.match(
    () => '',
    (Student student) => student.accommodations.join(', '),
  );

  @override
  Widget build(BuildContext context) {
    final Option<StudentDraft> draft = studentDraft(
      _lastName,
      _firstName,
      accommodations: parseAccommodations(_accommodations),
    );
    return VxBottomSheet(
      title: widget.student.match(() => t.students.add, (_) => t.students.edit),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            VxTextField(
              label: t.students.lastName,
              hint: Some(t.students.lastNameHint),
              initialValue: _lastName,
              autocorrect: false,
              textCapitalization: TextCapitalization.words,
              onChanged: Some((String value) => setState(() => _lastName = value)),
            ),
            const SizedBox(height: VxSpacing.fieldGap),
            VxTextField(
              label: t.students.firstName,
              hint: Some(t.students.firstNameHint),
              initialValue: _firstName,
              autocorrect: false,
              textCapitalization: TextCapitalization.words,
              onChanged: Some((String value) => setState(() => _firstName = value)),
            ),
            const SizedBox(height: VxSpacing.fieldGap),
            VxTextField(
              label: t.students.accommodations,
              hint: Some(t.students.accommodationsHint),
              initialValue: _accommodations,
              autocorrect: false,
              textCapitalization: TextCapitalization.characters,
              onChanged: Some((String value) => setState(() => _accommodations = value)),
            ),
            const SizedBox(height: VxSpacing.large),
            FilledButton(
              onPressed: draft.match(
                () => null,
                (StudentDraft draft) =>
                    () => Navigator.of(context).pop<StudentSheetResult>(StudentSheetSaved(draft)),
              ),
              child: Text(t.students.save),
            ),
            ...widget.student.match(
              () => const <Widget>[],
              (Student student) => <Widget>[
                const SizedBox(height: VxSpacing.small),
                StudentSheetDepartureButton(archived: student.archived),
                TextButton.icon(
                  style: VxTheme.dangerTextButton,
                  onPressed: () => Navigator.of(context).pop<StudentSheetResult>(const StudentSheetDeleted()),
                  icon: const Icon(VxIcons.delete, size: 16),
                  label: Text(t.students.delete),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
