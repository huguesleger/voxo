import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_list.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesContent extends StatelessWidget {
  const ClassesContent({required this.year, required this.classes, required this.writeFailure, super.key});

  final SchoolYearId year;
  final List<SchoolClass> classes;
  final Option<AppFailure> writeFailure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      ...writeFailure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
      ),
      classes.isEmpty
          ? VxMessageView(
              placement: VxMessagePlacement.tab,
              icon: const Some(VxIcons.classes),
              title: Some(t.classes.emptyTitle),
              message: t.classes.emptyMessage,
            )
          : ClassesList(year: year, classes: classes),
    ],
  );
}
