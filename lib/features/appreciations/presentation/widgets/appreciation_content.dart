import 'package:flutter/material.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_dictate_buttons.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_editor_card.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_student_header.dart';

class AppreciationContent extends StatelessWidget {
  const AppreciationContent({required this.editing, super.key});

  final AppreciationEditing editing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      AppreciationStudentHeader(editing: editing),
      const SizedBox(height: VxSpacing.large),
      ...editing.writeFailure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
      ),
      AppreciationEditorCard(editing: editing),
      const SizedBox(height: VxSpacing.medium),
      AppreciationDictateButtons(editing: editing),
    ],
  );
}
