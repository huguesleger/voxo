import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_student_header.dart';

class AppreciationHeader extends StatelessWidget {
  const AppreciationHeader({required this.editing, super.key});

  final Option<AppreciationEditing> editing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      ...editing.match(
        () => const <Widget>[],
        (AppreciationEditing editing) => <Widget>[AppreciationStudentHeader(editing: editing)],
      ),
    ],
  );
}
