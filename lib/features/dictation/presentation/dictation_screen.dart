import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';
import 'package:voxo/features/dictation/presentation/dictation_request.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_blocked_view.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_controls.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_live_view.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_microphone_off_actions.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_microphone_off_view.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_permission_actions.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_permission_view.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_session_layout.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_settings_watcher.dart';

class DictationScreen extends StatelessWidget {
  const DictationScreen({required this.request, super.key});

  final DictationRequest request;

  @override
  Widget build(BuildContext context) => BlocBuilder<DictationCubit, DictationState>(
    builder: (BuildContext context, DictationState state) => VxHeroPage(
      footer: switch (state) {
        final DictationActive active => Some(DictationControls(active: active)),
        DictationPermissionNeeded() => const Some(DictationPermissionActions()),
        DictationMicrophoneOff() => const Some(DictationMicrophoneOffActions()),
        DictationStarting() || DictationBlocked() => const None(),
      },
      child: DictationSettingsWatcher(
        child: switch (state) {
          DictationPermissionNeeded() => const DictationPermissionView(),
          DictationMicrophoneOff() => const DictationMicrophoneOffView(),
          DictationStarting() => DictationSessionLayout(request: request, body: const VxLoader(onBlue: true)),
          final DictationActive active => DictationSessionLayout(
            request: request,
            body: DictationLiveView(active: active, limit: request.characterLimit),
          ),
          DictationBlocked(:final AppFailure failure) => DictationSessionLayout(
            request: request,
            body: DictationBlockedView(failure: failure),
          ),
        },
      ),
    ),
  );
}
