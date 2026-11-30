import 'dart:async';
import 'dart:developer';

import 'package:fpdart/fpdart.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/dictation/domain/dictation_failure.dart';
import 'package:voxo/features/dictation/domain/speech_event.dart';
import 'package:voxo/features/dictation/domain/speech_recognizer.dart';

const String _frenchLocale = 'fr_FR';
const Duration _sessionLength = Duration(minutes: 5);
const Duration _silenceLength = Duration(seconds: 30);

final class SpeechToTextRecognizer implements SpeechRecognizer {
  SpeechToTextRecognizer([SpeechToText? speech]) : _speech = speech ?? SpeechToText();

  final SpeechToText _speech;
  StreamController<SpeechEvent>? _events;

  @override
  TaskEither<AppFailure, Unit> prepare() =>
      TaskEither<AppFailure, bool>.tryCatch(
        () => _speech.initialize(onError: _onError, onStatus: _onStatus),
        (Object error, StackTrace stack) {
          log('prepare', name: 'voxo.dictation', stackTrace: stack);
          return const SpeechUnavailable();
        },
      ).flatMap(
        (bool ready) => ready
            ? TaskEither<AppFailure, Unit>.right(unit)
            : TaskEither<AppFailure, Unit>.left(const SpeechPermissionDenied()),
      );

  @override
  Stream<SpeechEvent> listen() {
    unawaited(_events?.close());
    final StreamController<SpeechEvent> events = StreamController<SpeechEvent>();
    _events = events;
    unawaited(
      _speech
          .listen(
            onResult: (SpeechRecognitionResult result) =>
                events.add(SpeechHeard(words: result.recognizedWords, isFinal: result.finalResult)),
            listenOptions: SpeechListenOptions(
              localeId: _frenchLocale,
              partialResults: true,
              autoPunctuation: true,
              listenMode: ListenMode.dictation,
              onDevice: true,
              listenFor: _sessionLength,
              pauseFor: _silenceLength,
            ),
          )
          .catchError((Object error, StackTrace stack) {
            log('listen', name: 'voxo.dictation', stackTrace: stack);
            events.add(
              SpeechFailed(
                '$error'.contains('on device') ? const SpeechOnDeviceUnavailable() : const SpeechInterrupted(),
              ),
            );
          }),
    );
    return events.stream;
  }

  @override
  TaskEither<AppFailure, Unit> stop() => TaskEither<AppFailure, Unit>.tryCatch(
    () async {
      await _speech.stop();
      return unit;
    },
    (Object error, StackTrace stack) {
      log('stop', name: 'voxo.dictation', stackTrace: stack);
      return const SpeechInterrupted();
    },
  );

  void _onStatus(String status) => switch (status) {
    SpeechToText.doneStatus || SpeechToText.notListeningStatus => _events?.add(const SpeechEnded()),
    _ => null,
  };

  void _onError(SpeechRecognitionError error) {
    log(error.errorMsg, name: 'voxo.dictation');
    _events?.add(switch (error.errorMsg) {
      final String message when message.contains('permission') || message.contains('not_authorized') =>
        const SpeechFailed(SpeechPermissionDenied()),
      'error_assets_not_installed' ||
      'error_language_not_supported' ||
      'error_language_unavailable' => const SpeechFailed(SpeechOnDeviceUnavailable()),
      _ when error.permanent => const SpeechFailed(SpeechInterrupted()),
      _ => const SpeechEnded(),
    });
  }
}
