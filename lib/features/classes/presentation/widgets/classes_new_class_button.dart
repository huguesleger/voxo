import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_new_class_sheet.dart';

class ClassesNewClassButton extends StatelessWidget {
  const ClassesNewClassButton({super.key});

  Future<void> _open(BuildContext context) {
    final ClassesCubit cubit = context.read<ClassesCubit>();
    return VxBottomSheet.show<SchoolClassDraft>(context, builder: (_) => const ClassesNewClassSheet()).then(
      (SchoolClassDraft? draft) => Option<SchoolClassDraft>.fromNullable(draft).match(() {}, cubit.createClass),
    );
  }

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    onPressed: () => _open(context),
    icon: const Icon(VxIcons.add, size: 18),
    label: Text(t.classes.newClass),
  );
}
