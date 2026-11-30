import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/dictation/domain/speech_event.dart';

abstract interface class SpeechRecognizer {
  TaskEither<AppFailure, Unit> prepare();
  Stream<SpeechEvent> listen();
  TaskEither<AppFailure, Unit> stop();
}
