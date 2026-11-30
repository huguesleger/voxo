import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/widgets/students_departed.dart';
import 'package:voxo/features/students/presentation/widgets/students_list.dart';

class StudentsContent extends StatelessWidget {
  const StudentsContent({required this.loaded, required this.location, super.key});

  final StudentsLoaded loaded;
  final ClassLocation location;

  @override
  Widget build(BuildContext context) {
    final List<Student> present = presentStudents(loaded.students);
    final List<Student> shown = present.where((Student student) => matchesQuery(student, loaded.query)).toList();
    final List<Student> departed = departedStudents(loaded.students);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ...loaded.writeFailure.match(
          () => const <Widget>[],
          (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
        ),
        if (present.isEmpty)
          VxMessageView(
            placement: VxMessagePlacement.tab,
            icon: const Some(VxIcons.classes),
            title: Some(t.students.emptyTitle),
            message: t.students.emptyMessage,
            action: Some(
              VxMessageAction(
                label: t.rosterImport.title,
                onPressed: () => RosterImportPageRoute(
                  yearId: location.year.value,
                  classId: location.schoolClass.value,
                ).push<void>(context),
              ),
            ),
          )
        else ...<Widget>[
          VxSearchField(hint: t.students.search, onChanged: Some(context.read<StudentsCubit>().search)),
          const SizedBox(height: VxSpacing.medium),
          if (shown.isEmpty)
            VxMessageView(message: t.students.noMatch(query: loaded.query.trim()))
          else
            StudentsList(location: location, students: shown),
        ],
        if (departed.isNotEmpty) StudentsDeparted(location: location, students: departed),
      ],
    );
  }
}
