import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';

class AppreciationTopBar extends StatelessWidget {
  const AppreciationTopBar({required this.editing, super.key});

  final Option<AppreciationEditing> editing;

  @override
  Widget build(BuildContext context) {
    final AppreciationCubit cubit = context.read<AppreciationCubit>();
    return Row(
      children: <Widget>[
        VxRoundIconButton(
          icon: VxIcons.back,
          style: VxRoundIconStyle.onBlue,
          size: VxSpacing.tapTarget + 6,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        Expanded(
          child: Text(
            editing.match(
              () => '',
              (AppreciationEditing editing) => t.appreciations.studentPosition(
                index: studentPosition(editing.students, editing.current.id),
                total: editing.students.length,
              ),
            ),
            textAlign: TextAlign.center,
            style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted, fontWeight: FontWeight.w600),
          ),
        ),
        ...editing.match(
          () => const <Widget>[SizedBox(width: VxSpacing.tapTarget + 6)],
          (AppreciationEditing editing) => <Widget>[
            Opacity(
              opacity: neighbour(editing.students, editing.current.id, -1).isSome() ? 1 : 0.4,
              child: VxRoundIconButton(
                icon: VxIcons.previous,
                style: VxRoundIconStyle.onBlue,
                size: VxSpacing.tapTarget + 6,
                tooltip: Some(t.appreciations.previous),
                onPressed: cubit.previous,
              ),
            ),
            const SizedBox(width: VxSpacing.fieldGap),
            Opacity(
              opacity: neighbour(editing.students, editing.current.id, 1).isSome() ? 1 : 0.4,
              child: VxRoundIconButton(
                icon: VxIcons.next,
                style: VxRoundIconStyle.onBlue,
                size: VxSpacing.tapTarget + 6,
                tooltip: Some(t.appreciations.next),
                onPressed: cubit.next,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
