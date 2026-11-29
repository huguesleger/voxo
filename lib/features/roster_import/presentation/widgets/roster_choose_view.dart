import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';

class RosterChooseView extends StatelessWidget {
  const RosterChooseView({required this.failure, super.key});

  final Option<AppFailure> failure;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      ...failure.match(
        () => const <Widget>[],
        (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
      ),
      VxListCard(
        title: t.rosterImport.pickFile,
        subtitle: Some(t.rosterImport.pickFileDetail),
        leading: const Some(VxIconTile(icon: VxIcons.importList)),
        onTap: Some(context.read<RosterImportCubit>().pickFile),
      ),
      const SizedBox(height: VxSpacing.medium),
      VxInfoBanner(message: t.rosterImport.howTo),
    ],
  );
}
