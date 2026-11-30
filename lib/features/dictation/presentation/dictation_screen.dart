import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';
import 'package:voxo/features/dictation/presentation/dictation_request.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_blocked_view.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_controls.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_header.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_live_view.dart';

class DictationScreen extends StatelessWidget {
  const DictationScreen({required this.request, super.key});

  final DictationRequest request;

  @override
  Widget build(BuildContext context) => BlocBuilder<DictationCubit, DictationState>(
    builder: (BuildContext context, DictationState state) => VxHeroPage(
      footer: switch (state) {
        final DictationActive active => Some(DictationControls(active: active)),
        DictationStarting() || DictationBlocked() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          DictationHeader(request: request),
          const SizedBox(height: VxSpacing.large),
          Expanded(
            child: switch (state) {
              DictationStarting() => const VxLoader(onBlue: true),
              final DictationActive active => DictationLiveView(active: active, limit: request.characterLimit),
              DictationBlocked(:final AppFailure failure) => DictationBlockedView(failure: failure),
            },
          ),
        ],
      ),
    ),
  );
}
