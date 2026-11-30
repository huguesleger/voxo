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
        VxRoundIconButton(icon: VxIcons.back, onPressed: () => Navigator.of(context).maybePop()),
        Expanded(
          child: Text(t.appreciations.title, textAlign: TextAlign.center, style: VxTextStyles.caption),
        ),
        ...editing.match(
          () => const <Widget>[SizedBox(width: VxSpacing.tapTarget * 2)],
          (AppreciationEditing editing) => <Widget>[
            Opacity(
              opacity: neighbour(editing.students, editing.current.id, -1).isSome() ? 1 : 0.3,
              child: VxRoundIconButton(
                icon: VxIcons.previous,
                tooltip: Some(t.appreciations.previous),
                onPressed: cubit.previous,
              ),
            ),
            Opacity(
              opacity: neighbour(editing.students, editing.current.id, 1).isSome() ? 1 : 0.3,
              child: VxRoundIconButton(icon: VxIcons.next, tooltip: Some(t.appreciations.next), onPressed: cubit.next),
            ),
          ],
        ),
      ],
    );
  }
}
