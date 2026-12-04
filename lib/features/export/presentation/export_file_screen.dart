import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/presentation/bloc/export_file_cubit.dart';
import 'package:voxo/features/export/presentation/exported_file.dart';
import 'package:voxo/features/export/presentation/widgets/export_file_actions.dart';
import 'package:voxo/features/export/presentation/widgets/export_file_card.dart';
import 'package:voxo/features/export/presentation/widgets/export_file_message.dart';

class ExportFileScreen extends StatelessWidget {
  const ExportFileScreen({required this.exported, super.key});

  final ExportedFile exported;

  @override
  Widget build(BuildContext context) => BlocListener<ExportFileCubit, ExportFileState>(
    listener: (BuildContext context, ExportFileState state) => switch (state) {
      ExportFileIdle() => null,
      ExportFileSaved() => VxToast.show(context, title: t.export.saved, icon: VxIcons.check),
      ExportFileFailed(:final ExportFileAction action) => VxToast.show(
        context,
        title: switch (action) {
          ExportFileAction.share => t.export.shareFailedToast,
          ExportFileAction.save => t.export.saveFailedToast,
        },
        icon: VxIcons.alert,
        tone: VxTone.alert,
        subtitle: Some(t.export.fileStillReady),
        action: Some(
          VxToastAction(
            label: t.export.retry,
            onPressed: () => context.read<ExportFileCubit>().retry(action),
          ),
        ),
      ),
    },
    child: VxHeroPage(
      footer: const Some(ExportFileActions()),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            VxCloseTopBar(
              title: t.export.readyTopTitle,
              closeLabel: t.export.close,
              onClose: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: VxSpacing.medium),
            VxHeroIntro(
              illustration: Assets.illustrations.exportReady,
              illustrationHeight: 160,
              title: t.export.readyTitle,
              message: ExportFileMessage(className: exported.className),
            ),
            const SizedBox(height: VxSpacing.large),
            ExportFileCard(exported: exported),
            const SizedBox(height: VxSpacing.fieldGap),
            VxInfoBanner(message: t.export.readyTip, onBlue: true),
          ],
        ),
      ),
    ),
  );
}
