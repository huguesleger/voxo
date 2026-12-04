import 'package:flutter/material.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_edit_student_button.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_dictate_buttons.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_editor_card.dart';

class AppreciationContent extends StatelessWidget {
  const AppreciationContent({required this.editing, super.key});

  final AppreciationEditing editing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      ...editing.writeFailure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
      ),
      AppreciationEditorCard(editing: editing),
      const SizedBox(height: VxSpacing.large),
      AppreciationDictateButtons(editing: editing),
      const SizedBox(height: VxSpacing.medium),
      AppreciationEditStudentButton(editing: editing),
    ],
  );
}
