import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_copy_button.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_counter.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_text_editor.dart';

class AppreciationEditorCard extends StatelessWidget {
  const AppreciationEditorCard({required this.editing, super.key});

  final AppreciationEditing editing;

  @override
  Widget build(BuildContext context) => VxCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(t.appreciations.label, style: VxTextStyles.caption.copyWith(color: VxColors.ink)),
            ),
            AppreciationCounter(text: editing.text, limit: editing.year.characterLimit),
            AppreciationCopyButton(text: editing.text),
          ],
        ),
        const SizedBox(height: VxSpacing.small),
        AppreciationTextEditor(
          key: ValueKey<String>(editing.current.id.value),
          text: editing.text,
          onChanged: context.read<AppreciationCubit>().edit,
        ),
        if (isOverLimit(editing.text, editing.year.characterLimit))
          Text(
            t.appreciations.overLimit(
              count: characterCount(editing.text) - editing.year.characterLimit.getOrElse(() => 0),
            ),
            style: VxTextStyles.caption.copyWith(color: VxColors.error),
          ),
      ],
    ),
  );
}
