import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';
import 'package:voxo/features/roster_import/presentation/widgets/roster_choose_view.dart';
import 'package:voxo/features/roster_import/presentation/widgets/roster_confirm_actions.dart';
import 'package:voxo/features/roster_import/presentation/widgets/roster_preview_view.dart';

class RosterImportScreen extends StatelessWidget {
  const RosterImportScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocConsumer<RosterImportCubit, RosterImportState>(
    listener: (BuildContext context, RosterImportState state) => switch (state) {
      RosterImported() => Navigator.of(context).maybePop(),
      RosterChoosing() || RosterReading() || RosterPreview() || RosterSaving() => null,
    },
    builder: (BuildContext context, RosterImportState state) => VxPage(
      footer: switch (state) {
        final RosterPreview preview => Some(RosterConfirmActions(preview: preview)),
        RosterChoosing() || RosterReading() || RosterSaving() || RosterImported() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          VxTopBar(title: t.rosterImport.title, onBack: Some(() => Navigator.of(context).maybePop())),
          const SizedBox(height: VxSpacing.large),
          switch (state) {
            RosterChoosing(:final failure) => RosterChooseView(failure: failure),
            final RosterPreview preview => RosterPreviewView(preview: preview),
            RosterReading() || RosterSaving() || RosterImported() => const VxLoader(),
          },
        ],
      ),
    ),
  );
}
