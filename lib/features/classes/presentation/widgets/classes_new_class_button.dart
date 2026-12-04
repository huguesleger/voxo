import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/widgets/class_sheet.dart';
import 'package:voxo/features/classes/presentation/widgets/class_sheet_result.dart';

class ClassesNewClassButton extends StatelessWidget {
  const ClassesNewClassButton({required this.label, this.compact = false, super.key});

  final String label;
  final bool compact;

  Future<void> _open(BuildContext context) {
    final ClassesCubit cubit = context.read<ClassesCubit>();
    return VxBottomSheet.show<ClassSheetResult>(context, builder: (_) => const ClassSheet(schoolClass: None())).then(
      (ClassSheetResult? result) => Option<ClassSheetResult>.fromNullable(result).match(
        () {},
        (ClassSheetResult result) => switch (result) {
          ClassSheetSaved(:final draft) => cubit.createClass(draft),
          ClassSheetDeleted() => null,
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    style: compact
        ? FilledButton.styleFrom(
            minimumSize: const Size(0, VxSpacing.buttonHeight),
            padding: const EdgeInsets.symmetric(horizontal: VxSpacing.extraLarge),
          )
        : null,
    onPressed: () => _open(context),
    icon: const Icon(VxIcons.add, size: 18),
    label: Text(label),
  );
}
