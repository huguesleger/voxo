import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

class DictationMicrophoneOffActions extends StatelessWidget {
  const DictationMicrophoneOffActions({super.key});

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    style: VxTheme.mintButton,
    onPressed: context.read<DictationCubit>().openSettings,
    icon: const Icon(VxIcons.settings, size: 18),
    label: Text(t.dictation.openSettings),
  );
}
