import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Option, Some;
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/domain/rules/class_rules.dart';

class ClassesNewClassSheet extends StatefulWidget {
  const ClassesNewClassSheet({super.key});

  @override
  State<ClassesNewClassSheet> createState() => _ClassesNewClassSheetState();
}

class _ClassesNewClassSheetState extends State<ClassesNewClassSheet> {
  String _name = '';
  String _subject = '';

  @override
  Widget build(BuildContext context) {
    final Option<SchoolClassDraft> draft = classDraft(_name, _subject);
    return VxBottomSheet(
      title: t.classes.newClass,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          VxTextField(
            label: t.classes.name,
            hint: Some(t.classes.nameHint),
            onChanged: Some((String name) => setState(() => _name = name)),
          ),
          const SizedBox(height: VxSpacing.fieldGap),
          VxTextField(
            label: t.classes.subject,
            hint: Some(t.classes.subjectHint),
            textCapitalization: TextCapitalization.sentences,
            onChanged: Some((String subject) => setState(() => _subject = subject)),
          ),
          const SizedBox(height: VxSpacing.large),
          FilledButton(
            onPressed: draft.match(
              () => null,
              (SchoolClassDraft draft) =>
                  () => Navigator.of(context).pop(draft),
            ),
            child: Text(t.classes.create),
          ),
        ],
      ),
    );
  }
}
