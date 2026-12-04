import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/class_location.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/students_bone_mock.dart';
import 'package:voxo/features/students/presentation/widgets/students_content.dart';
import 'package:voxo/features/students/presentation/widgets/students_empty_actions.dart';
import 'package:voxo/features/students/presentation/widgets/students_header.dart';
import 'package:voxo/features/students/presentation/widgets/students_next_action.dart';
import 'package:voxo/features/students/presentation/widgets/students_top_bar.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({required this.location, super.key});

  final ClassLocation location;

  @override
  Widget build(BuildContext context) => BlocConsumer<StudentsCubit, StudentsState>(
    listenWhen: (StudentsState previous, StudentsState current) => current is StudentsClassDeleted,
    listener: (BuildContext context, StudentsState state) => const ClassesPageRoute().go(context),
    builder: (BuildContext context, StudentsState state) => VxBandPage(
      footer: switch (state) {
        final StudentsLoaded loaded when presentStudents(loaded.students).isEmpty => Some(
          StudentsEmptyActions(location: location),
        ),
        final StudentsLoaded loaded => Some(StudentsNextAction(loaded: loaded, location: location)),
        StudentsLoading() ||
        StudentsMissing() ||
        StudentsFailed() ||
        StudentsDeletingClass() ||
        StudentsClassDeleted() => const None(),
      },
      topBar: Some(
        StudentsTopBar(
          location: location,
          schoolClass: switch (state) {
            final StudentsLoaded loaded => Some(loaded.schoolClass),
            StudentsLoading() ||
            StudentsMissing() ||
            StudentsFailed() ||
            StudentsDeletingClass() ||
            StudentsClassDeleted() => const None(),
          },
          exportable: switch (state) {
            final StudentsLoaded loaded => presentStudents(loaded.students).isNotEmpty,
            StudentsLoading() ||
            StudentsMissing() ||
            StudentsFailed() ||
            StudentsDeletingClass() ||
            StudentsClassDeleted() => false,
          },
        ),
      ),
      header: switch (state) {
        StudentsLoading() => VxSkeletonizer(
          onBlue: true,
          child: StudentsHeader(location: location, loaded: Some(studentsLoadedBoneMock)),
        ),
        final StudentsLoaded loaded => StudentsHeader(location: location, loaded: Some(loaded)),
        StudentsDeletingClass(:final StudentsLoaded previous) => StudentsHeader(
          location: location,
          loaded: Some(previous),
        ),
        StudentsMissing() || StudentsFailed() || StudentsClassDeleted() => StudentsHeader(
          location: location,
          loaded: const None(),
        ),
      },
      overlap: switch (state) {
        StudentsLoading() => Some(VxSkeletonizer(child: VxSearchField(hint: t.students.search, floating: true))),
        final StudentsLoaded loaded when presentStudents(loaded.students).isNotEmpty => Some(
          VxSearchField(
            hint: t.students.search,
            floating: true,
            onChanged: Some(context.read<StudentsCubit>().search),
          ),
        ),
        StudentsLoaded() ||
        StudentsMissing() ||
        StudentsFailed() ||
        StudentsDeletingClass() ||
        StudentsClassDeleted() => const None(),
      },
      child: switch (state) {
        StudentsLoading() => VxSkeletonizer(
          child: StudentsContent(loaded: studentsLoadedBoneMock, location: location),
        ),
        StudentsMissing() => VxMessageView(
          placement: VxMessagePlacement.tab,
          title: Some(t.students.missingTitle),
          message: t.students.missingMessage,
        ),
        final StudentsLoaded loaded => StudentsContent(loaded: loaded, location: location),
        StudentsDeletingClass() || StudentsClassDeleted() => const VxLoader(),
        StudentsFailed(:final AppFailure failure) => FailureView(failure: failure),
      },
    ),
  );
}
