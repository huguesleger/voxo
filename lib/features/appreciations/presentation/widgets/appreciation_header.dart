import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_student_header.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_top_bar.dart';

class AppreciationHeader extends StatelessWidget {
  const AppreciationHeader({required this.editing, super.key});

  final Option<AppreciationEditing> editing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      AppreciationTopBar(editing: editing),
      ...editing.match(
        () => const <Widget>[],
        (AppreciationEditing editing) => <Widget>[
          const SizedBox(height: VxSpacing.large),
          AppreciationStudentHeader(editing: editing),
        ],
      ),
    ],
  );
}
