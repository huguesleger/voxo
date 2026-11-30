import 'package:voxo/core/core.dart';

sealed class SpeechEvent {
  const SpeechEvent();
}

final class SpeechHeard extends SpeechEvent {
  const SpeechHeard({required this.words, required this.isFinal});
  final String words;
  final bool isFinal;
}

final class SpeechEnded extends SpeechEvent {
  const SpeechEnded();
}

final class SpeechFailed extends SpeechEvent {
  const SpeechFailed(this.failure);
  final AppFailure failure;
}
