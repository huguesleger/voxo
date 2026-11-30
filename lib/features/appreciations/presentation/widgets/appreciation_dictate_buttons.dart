import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/dictation/presentation/dictation_request.dart';
import 'package:voxo/features/school_years/presentation/period_label.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

class AppreciationDictateButtons extends StatelessWidget {
  const AppreciationDictateButtons({required this.editing, super.key});

  final AppreciationEditing editing;

  Future<void> _dictate(BuildContext context, {required bool replace}) {
    final AppreciationCubit cubit = context.read<AppreciationCubit>();
    return DictationPageRoute(
          $extra: DictationRequest(
            studentName: studentFullName(editing.current),
            initials: studentInitials(editing.current),
            caption: t.appreciations.caption(
              schoolClass: editing.schoolClass.name,
              period: periodLabel(editing.year.activePeriod),
            ),
            position: t.appreciations.position(
              schoolClass: editing.schoolClass.name,
              index: studentPosition(editing.students, editing.current.id),
              total: editing.students.length,
            ),
            characterLimit: editing.year.characterLimit,
          ),
        )
        .push<String>(context)
        .then(
          (String? text) => Option<String>.fromNullable(text).match(
            () {},
            (String text) => cubit.applyDictation(text, replace: replace),
          ),
        );
  }

  @override
  Widget build(BuildContext context) => editing.text.trim().isEmpty
      ? FilledButton.icon(
          style: VxTheme.mintButton,
          onPressed: () => _dictate(context, replace: true),
          icon: const Icon(VxIcons.microphone, size: 18),
          label: Text(t.appreciations.dictate),
        )
      : Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _dictate(context, replace: true),
                icon: const Icon(VxIcons.restart, size: 16),
                label: Text(t.appreciations.redictate),
              ),
            ),
            const SizedBox(width: VxSpacing.small),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _dictate(context, replace: false),
                icon: const Icon(VxIcons.microphone, size: 16),
                label: Text(t.appreciations.complete),
              ),
            ),
          ],
        );
}
