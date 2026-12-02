import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

class DictationControls extends StatelessWidget {
  const DictationControls({required this.active, super.key});

  final DictationActive active;

  Future<void> _finish(BuildContext context) {
    final NavigatorState navigator = Navigator.of(context);
    return context.read<DictationCubit>().finish().then(navigator.pop<String>);
  }

  @override
  Widget build(BuildContext context) {
    final DictationCubit cubit = context.read<DictationCubit>();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: VxControlButton(icon: VxIcons.restart, label: t.dictation.restart, onPressed: cubit.restart),
        ),
        Expanded(
          flex: 2,
          child: VxRecordButton(
            icon: VxIcons.microphone,
            label: active.listening ? t.dictation.release : t.dictation.hold,
            pressed: active.listening,
            onHoldStart: cubit.hold,
            onHoldEnd: cubit.release,
          ),
        ),
        Expanded(
          child: VxControlButton(
            icon: VxIcons.check,
            label: t.dictation.finish,
            emphasized: true,
            onPressed: () => _finish(context),
          ),
        ),
      ],
    );
  }
}
