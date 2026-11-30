import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_content.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_footer.dart';
import 'package:voxo/features/appreciations/presentation/widgets/appreciation_top_bar.dart';

class AppreciationScreen extends StatelessWidget {
  const AppreciationScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<AppreciationCubit, AppreciationState>(
    builder: (BuildContext context, AppreciationState state) => VxPage(
      footer: switch (state) {
        final AppreciationEditing editing => Some(AppreciationFooter(editing: editing)),
        AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AppreciationTopBar(
            editing: switch (state) {
              final AppreciationEditing editing => Some(editing),
              AppreciationLoading() || AppreciationMissing() || AppreciationFailed() => const None(),
            },
          ),
          const SizedBox(height: VxSpacing.large),
          switch (state) {
            AppreciationLoading() => const VxLoader(),
            AppreciationMissing() => VxMessageView(
              placement: VxMessagePlacement.tab,
              title: Some(t.appreciations.missingTitle),
              message: t.appreciations.missingMessage,
            ),
            final AppreciationEditing editing => AppreciationContent(editing: editing),
            AppreciationFailed(:final AppFailure failure) => FailureView(failure: failure),
          },
        ],
      ),
    ),
  );
}
