import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_list.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_summary_card.dart';

class ClassesContent extends StatelessWidget {
  const ClassesContent({required this.overview, required this.writeFailure, super.key});

  final YearOverview overview;
  final Option<AppFailure> writeFailure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      ...writeFailure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
      ),
      if (overview.classes.isEmpty)
        VxMessageView(
          placement: VxMessagePlacement.tab,
          icon: const Some(VxIcons.classes),
          title: Some(t.classes.emptyTitle),
          message: t.classes.emptyMessage,
        )
      else ...<Widget>[
        ClassesSummaryCard(overview: overview),
        const SizedBox(height: VxSpacing.large),
        ClassesList(overview: overview),
      ],
    ],
  );
}
