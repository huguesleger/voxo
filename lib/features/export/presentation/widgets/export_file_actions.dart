import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/presentation/bloc/export_file_cubit.dart';

class ExportFileActions extends StatelessWidget {
  const ExportFileActions({super.key});

  @override
  Widget build(BuildContext context) {
    final ExportFileCubit cubit = context.read<ExportFileCubit>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton.icon(
          style: VxTheme.mintButton,
          onPressed: cubit.share,
          icon: const Icon(VxIcons.share),
          label: Text(t.export.shareFile),
        ),
        const SizedBox(height: VxSpacing.fieldGap),
        OutlinedButton.icon(
          style: VxTheme.onBlueOutlinedButton,
          onPressed: cubit.save,
          icon: const Icon(VxIcons.folder),
          label: Text(switch (defaultTargetPlatform) {
            TargetPlatform.iOS || TargetPlatform.macOS => t.export.saveIos,
            TargetPlatform.android ||
            TargetPlatform.fuchsia ||
            TargetPlatform.linux ||
            TargetPlatform.windows => t.export.saveAndroid,
          }),
        ),
      ],
    );
  }
}
