part of 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

@immutable
sealed class DictationState {
  const DictationState();
}

final class DictationStarting extends DictationState {
  const DictationStarting();
}

final class DictationActive extends DictationState {
  const DictationActive({
    required this.confirmed,
    required this.pending,
    required this.elapsed,
    required this.listening,
    required this.interruption,
  });

  final String confirmed;
  final String pending;
  final Duration elapsed;
  final bool listening;
  final Option<AppFailure> interruption;

  DictationActive copyWith({
    String? confirmed,
    String? pending,
    Duration? elapsed,
    bool? listening,
    Option<AppFailure>? interruption,
  }) => DictationActive(
    confirmed: confirmed ?? this.confirmed,
    pending: pending ?? this.pending,
    elapsed: elapsed ?? this.elapsed,
    listening: listening ?? this.listening,
    interruption: interruption ?? this.interruption,
  );
}

final class DictationBlocked extends DictationState {
  const DictationBlocked(this.failure);
  final AppFailure failure;
}

final class DictationPermissionNeeded extends DictationState {
  const DictationPermissionNeeded();
}

final class DictationMicrophoneOff extends DictationState {
  const DictationMicrophoneOff();
}
