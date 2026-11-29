import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/roster_import/domain/rules/roster_rules.dart';
import 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';

class RosterConfirmActions extends StatelessWidget {
  const RosterConfirmActions({required this.preview, super.key});

  final RosterPreview preview;

  @override
  Widget build(BuildContext context) {
    final RosterImportCubit cubit = context.read<RosterImportCubit>();
    final int count = newDrafts(rosterCandidates(preview.drafts, preview.existing)).length;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton(
          onPressed: count == 0 ? null : cubit.confirm,
          child: Text(count == 1 ? t.rosterImport.confirmSingle : t.rosterImport.confirmSeveral(count: count)),
        ),
        TextButton(onPressed: cubit.restart, child: Text(t.rosterImport.restart)),
      ],
    );
  }
}
