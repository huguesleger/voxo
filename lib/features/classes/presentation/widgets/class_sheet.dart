import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Option, Some;
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';
import 'package:voxo/features/classes/presentation/widgets/class_sheet_result.dart';

class ClassSheet extends StatefulWidget {
  const ClassSheet({required this.schoolClass, super.key});

  final Option<SchoolClass> schoolClass;

  @override
  State<ClassSheet> createState() => _ClassSheetState();
}

class _ClassSheetState extends State<ClassSheet> {
  late String _name = widget.schoolClass.match(() => '', (SchoolClass schoolClass) => schoolClass.name);
  late String _subject = widget.schoolClass.match(
    () => '',
    (SchoolClass schoolClass) => schoolClass.subject.match(() => '', (String subject) => subject),
  );

  @override
  Widget build(BuildContext context) {
    final Option<SchoolClassDraft> draft = classDraft(_name, _subject);
    return VxBottomSheet(
      title: widget.schoolClass.match(() => t.classes.newClass, (_) => t.classes.editClass),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            VxTextField(
              label: t.classes.name,
              hint: Some(t.classes.nameHint),
              initialValue: _name,
              onChanged: Some((String name) => setState(() => _name = name)),
            ),
            const SizedBox(height: VxSpacing.fieldGap),
            VxTextField(
              label: t.classes.subject,
              hint: Some(t.classes.subjectHint),
              initialValue: _subject,
              textCapitalization: TextCapitalization.sentences,
              onChanged: Some((String subject) => setState(() => _subject = subject)),
            ),
            const SizedBox(height: VxSpacing.large),
            FilledButton(
              onPressed: draft.match(
                () => null,
                (SchoolClassDraft draft) =>
                    () => Navigator.of(context).pop<ClassSheetResult>(ClassSheetSaved(draft)),
              ),
              child: Text(widget.schoolClass.match(() => t.classes.create, (_) => t.classes.save)),
            ),
            ...widget.schoolClass.match(
              () => const <Widget>[],
              (_) => <Widget>[
                const SizedBox(height: VxSpacing.small),
                TextButton.icon(
                  style: VxTheme.dangerTextButton,
                  onPressed: () => Navigator.of(context).pop<ClassSheetResult>(const ClassSheetDeleted()),
                  icon: const Icon(VxIcons.delete, size: 16),
                  label: Text(t.classes.deleteClass),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
