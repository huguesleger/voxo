import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/students_bone_mock.dart';
import 'package:voxo/features/students/presentation/widgets/students_add_button.dart';
import 'package:voxo/features/students/presentation/widgets/students_content.dart';
import 'package:voxo/features/students/presentation/widgets/students_header.dart';
import 'package:voxo/features/students/presentation/widgets/students_list.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({required this.target, super.key});

  final RosterImportPageRoute target;

  @override
  Widget build(BuildContext context) => BlocBuilder<StudentsCubit, StudentsState>(
    builder: (BuildContext context, StudentsState state) => VxPage(
      footer: switch (state) {
        StudentsLoaded() => const Some(StudentsAddButton()),
        StudentsLoading() || StudentsMissing() || StudentsFailed() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          StudentsHeader(
            target: target,
            loaded: switch (state) {
              final StudentsLoaded loaded => Some(loaded),
              StudentsLoading() || StudentsMissing() || StudentsFailed() => const None(),
            },
          ),
          const SizedBox(height: VxSpacing.large),
          switch (state) {
            StudentsLoading() => VxSkeletonizer(child: StudentsList(students: studentsBoneMock)),
            StudentsMissing() => VxMessageView(
              placement: VxMessagePlacement.tab,
              title: Some(t.students.missingTitle),
              message: t.students.missingMessage,
            ),
            final StudentsLoaded loaded => StudentsContent(loaded: loaded, target: target),
            StudentsFailed(:final AppFailure failure) => FailureView(failure: failure),
          },
        ],
      ),
    ),
  );
}
