import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/classes_bone_mock.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_content.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_header.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_list.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_new_class_button.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_no_year_view.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ClassesCubit, ClassesState>(
    builder: (BuildContext context, ClassesState state) => VxPage(
      footer: switch (state) {
        ClassesLoaded() => const Some(ClassesNewClassButton()),
        ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ClassesHeader(
            period: switch (state) {
              ClassesLoaded(:final year) => Some(year),
              ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => const None(),
            },
          ),
          const SizedBox(height: VxSpacing.large),
          switch (state) {
            ClassesLoading() => VxSkeletonizer(
              child: ClassesList(year: const SchoolYearId(''), classes: classesBoneMock),
            ),
            ClassesWithoutYear() => const ClassesNoYearView(),
            ClassesLoaded(:final year, :final classes, :final writeFailure) => ClassesContent(
              year: year.id,
              classes: classes,
              writeFailure: writeFailure,
            ),
            ClassesFailed(:final AppFailure failure) => FailureView(failure: failure),
          },
        ],
      ),
    ),
  );
}
