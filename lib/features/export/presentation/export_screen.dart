import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/presentation/bloc/export_cubit.dart';
import 'package:voxo/features/export/presentation/export_bone_mock.dart';
import 'package:voxo/features/export/presentation/widgets/export_actions.dart';
import 'package:voxo/features/export/presentation/widgets/export_content.dart';
import 'package:voxo/features/export/presentation/widgets/export_header.dart';
import 'package:voxo/features/export/presentation/widgets/export_top_bar.dart';

class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ExportCubit, ExportState>(
    builder: (BuildContext context, ExportState state) => VxBandPage(
      footer: switch (state) {
        final ExportReady ready => Some(ExportActions(ready: ready)),
        ExportLoading() || ExportEmpty() || ExportFailed() => const None(),
      },
      topBar: Navigator.of(context).canPop() ? const Some(ExportTopBar()) : const None(),
      header: const ExportHeader(),
      child: switch (state) {
        ExportLoading() => VxSkeletonizer(child: ExportContent(ready: exportBoneMock)),
        ExportEmpty() => VxMessageView(
          placement: VxMessagePlacement.tab,
          icon: const Some(VxIcons.file),
          title: Some(t.export.noClassTitle),
          message: t.export.noClassMessage,
        ),
        final ExportReady ready => ExportContent(ready: ready),
        ExportFailed(:final AppFailure failure) => FailureView(failure: failure),
      },
    ),
  );
}
