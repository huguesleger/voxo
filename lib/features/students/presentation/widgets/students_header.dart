import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';

class StudentsHeader extends StatelessWidget {
  const StudentsHeader({required this.loaded, required this.location, super.key});

  final Option<StudentsLoaded> loaded;
  final ClassLocation location;

  String _students(int count) => switch (count) {
    0 => t.students.zero,
    1 => t.students.single,
    _ => t.students.several(count: count),
  };

  String _written(int count) => switch (count) {
    0 => t.students.writtenZero,
    1 => t.students.writtenSingle,
    _ => t.students.writtenSeveral(count: count),
  };

  @override
  Widget build(BuildContext context) {
    final Option<(int, int)> counts = loaded.map((StudentsLoaded loaded) {
      final List<Student> present = presentStudents(loaded.students);
      return (present.length, writtenCount(present, loaded.appreciations));
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            VxRoundIconButton(
              icon: VxIcons.back,
              style: VxRoundIconStyle.onBlue,
              size: VxSpacing.tapTarget + 6,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            const Spacer(),
            ...loaded.match(
              () => const <Widget>[],
              (_) => <Widget>[
                VxRoundIconButton(
                  icon: VxIcons.download,
                  style: VxRoundIconStyle.onBlue,
                  size: VxSpacing.tapTarget + 6,
                  tooltip: Some(t.students.export),
                  onPressed: () => ExportPageRoute(
                    yearId: location.year.value,
                    classId: location.schoolClass.value,
                  ).push<void>(context),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: VxSpacing.large),
        Semantics(
          header: true,
          child: Text(
            loaded.match(() => '', (StudentsLoaded loaded) => loaded.schoolClass.name),
            style: VxTextStyles.display,
          ),
        ),
        ...counts.match(
          () => const <Widget>[],
          ((int, int) counts) => <Widget>[
            const SizedBox(height: VxSpacing.small),
            Text(
              t.students.summary(students: _students(counts.$1), written: _written(counts.$2)),
              style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
            ),
            const SizedBox(height: VxSpacing.large),
            VxProgressBar(value: counts.$1 == 0 ? 0 : counts.$2 / counts.$1, onBlue: true),
          ],
        ),
      ],
    );
  }
}
