import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/bloc/students_filter.dart';
import 'package:voxo/features/students/presentation/widgets/students_add_button.dart';
import 'package:voxo/features/students/presentation/widgets/students_departed.dart';
import 'package:voxo/features/students/presentation/widgets/students_filters.dart';
import 'package:voxo/features/students/presentation/widgets/students_list.dart';
import 'package:voxo/features/students/presentation/widgets/students_list_actions.dart';

class StudentsContent extends StatelessWidget {
  const StudentsContent({required this.loaded, required this.location, super.key});

  final StudentsLoaded loaded;
  final ClassLocation location;

  bool _inFilter(Student student) => switch (loaded.filter) {
    StudentsFilter.all => true,
    StudentsFilter.todo => !isWritten(loaded.appreciations, student.id),
    StudentsFilter.written => isWritten(loaded.appreciations, student.id),
  };

  @override
  Widget build(BuildContext context) {
    final List<Student> present = presentStudents(loaded.students);
    final List<Student> shown = present
        .where((Student student) => matchesQuery(student, loaded.query) && _inFilter(student))
        .toList();
    final List<Student> departed = departedStudents(loaded.students);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ...loaded.writeFailure.match(
          () => const <Widget>[],
          (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
        ),
        if (present.isEmpty) ...<Widget>[
          VxMessageView(
            placement: VxMessagePlacement.tab,
            icon: const Some(VxIcons.classes),
            title: Some(t.students.emptyTitle),
            message: t.students.emptyMessage,
            action: Some(
              VxMessageAction(
                label: t.students.importList,
                onPressed: () => RosterImportPageRoute(
                  yearId: location.year.value,
                  classId: location.schoolClass.value,
                ).push<void>(context),
              ),
            ),
          ),
          const SizedBox(height: VxSpacing.small),
          const StudentsAddButton(),
        ] else ...<Widget>[
          VxSearchField(hint: t.students.search, onChanged: Some(context.read<StudentsCubit>().search)),
          const SizedBox(height: VxSpacing.medium),
          StudentsFilters(
            selected: loaded.filter,
            total: present.length,
            written: writtenCount(present, loaded.appreciations),
          ),
          const SizedBox(height: VxSpacing.medium),
          if (shown.isEmpty)
            VxMessageView(
              message: loaded.query.trim().isEmpty
                  ? t.students.filterEmpty
                  : t.students.noMatch(query: loaded.query.trim()),
            )
          else
            StudentsList(location: location, students: shown, appreciations: loaded.appreciations),
          StudentsListActions(location: location),
        ],
        if (departed.isNotEmpty)
          StudentsDeparted(location: location, students: departed, appreciations: loaded.appreciations),
      ],
    );
  }
}
