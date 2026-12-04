import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

class DictationPermissionActions extends StatelessWidget {
  const DictationPermissionActions({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      FilledButton(
        style: VxTheme.mintButton,
        onPressed: context.read<DictationCubit>().allow,
        child: Text(t.dictation.allowMicrophone),
      ),
      const SizedBox(height: VxSpacing.small),
      TextButton(
        style: VxTheme.onBlueTextButton,
        onPressed: () => Navigator.of(context).pop(),
        child: Text(t.dictation.later),
      ),
    ],
  );
}
