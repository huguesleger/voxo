import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/rules/class_progress_rules.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/classes_bone_mock.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_content.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_header.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_list.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_new_class_button.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_no_year_view.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_resume_card.dart';

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ClassesCubit, ClassesState>(
    builder: (BuildContext context, ClassesState state) => VxBandPage(
      footer: switch (state) {
        ClassesLoaded(:final overview) when overview.classes.isEmpty => const None(),
        ClassesLoaded() => Some(ClassesNewClassButton(label: t.classes.newClass)),
        ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => const None(),
      },
      header: ClassesHeader(
        overview: switch (state) {
          ClassesLoaded(:final overview) => Some(overview),
          ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => const None(),
        },
      ),
      overlap: switch (state) {
        ClassesLoaded(:final overview) => resumePoint(
          overview,
        ).map((ResumePoint point) => ClassesResumeCard(year: overview.year.id, point: point)),
        ClassesLoading() || ClassesWithoutYear() || ClassesFailed() => const None(),
      },
      child: switch (state) {
        ClassesLoading() => VxSkeletonizer(child: ClassesList(overview: classesBoneMock)),
        ClassesWithoutYear() => const ClassesNoYearView(),
        ClassesLoaded(:final overview, :final writeFailure) => ClassesContent(
          overview: overview,
          writeFailure: writeFailure,
        ),
        ClassesFailed(:final AppFailure failure) => FailureView(failure: failure),
      },
    ),
  );
}
