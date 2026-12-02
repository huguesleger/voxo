import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/dictation/domain/dictation_failure.dart';
import 'package:voxo/features/dictation/domain/speech_event.dart';
import 'package:voxo/features/dictation/domain/speech_recognizer.dart';

part 'package:voxo/features/dictation/presentation/bloc/dictation_state.dart';

final class DictationCubit extends SafeCubit<DictationState> {
  DictationCubit({String initialText = '', SpeechRecognizer? recognizer, Stream<void>? ticks})
    : _initialText = initialText.trim(),
      _recognizer = recognizer ?? getIt.get<SpeechRecognizer>(),
      _ticks = ticks ?? Stream<void>.periodic(const Duration(seconds: 1)),
      super(const DictationStarting());

  final String _initialText;
  final SpeechRecognizer _recognizer;
  final Stream<void> _ticks;
  StreamSubscription<SpeechEvent>? _speech;
  StreamSubscription<void>? _clock;

  Future<void> start() => _recognizer.prepare().match((AppFailure failure) => emit(DictationBlocked(failure)), (_) {
    emit(
      DictationActive(
        confirmed: _initialText,
        pending: '',
        elapsed: Duration.zero,
        listening: false,
        interruption: const None(),
      ),
    );
    _clock = _ticks.listen((_) => _tick());
  }).run();

  void _tick() => switch (state) {
    final DictationActive active when active.listening => emit(
      active.copyWith(elapsed: active.elapsed + const Duration(seconds: 1)),
    ),
    DictationActive() || DictationStarting() || DictationBlocked() => null,
  };

  void _listen() {
    unawaited(_speech?.cancel());
    _speech = _recognizer.listen().listen(_onSpeech);
  }

  void _onSpeech(SpeechEvent event) => switch ((state, event)) {
    (final DictationActive active, SpeechHeard(:final String words, isFinal: true)) => emit(
      active.copyWith(confirmed: appendDictation(active.confirmed, words), pending: ''),
    ),
    (final DictationActive active, SpeechHeard(:final String words, isFinal: false)) => emit(
      active.copyWith(pending: words),
    ),
    (final DictationActive active, SpeechEnded()) when active.listening => _continue(active),
    (final DictationActive active, SpeechEnded()) => emit(_committed(active)),
    (DictationActive(), SpeechFailed(:final AppFailure failure))
        when failure is SpeechPermissionDenied || failure is SpeechOnDeviceUnavailable =>
      _block(failure),
    (final DictationActive active, SpeechFailed(:final AppFailure failure)) => emit(
      _committed(active).copyWith(listening: false, interruption: Some(failure)),
    ),
    (DictationStarting(), _) || (DictationBlocked(), _) => null,
  };

  void _continue(DictationActive active) {
    emit(_committed(active));
    _listen();
  }

  void _block(AppFailure failure) {
    unawaited(_speech?.cancel());
    emit(DictationBlocked(failure));
  }

  DictationActive _committed(DictationActive active) =>
      active.copyWith(confirmed: appendDictation(active.confirmed, active.pending), pending: '');

  void hold() => switch (state) {
    final DictationActive active when !active.listening => _hold(active),
    DictationActive() || DictationStarting() || DictationBlocked() => null,
  };

  void _hold(DictationActive active) {
    emit(_committed(active).copyWith(listening: true, interruption: const None()));
    _listen();
  }

  Future<void> release() => switch (state) {
    final DictationActive active when active.listening => _release(active),
    DictationActive() || DictationStarting() || DictationBlocked() => Future<void>.value(),
  };

  Future<void> _release(DictationActive active) {
    emit(active.copyWith(listening: false));
    return _recognizer.stop().run();
  }

  Future<void> restart() async {
    await _recognizer.stop().run();
    await _speech?.cancel();
    emit(
      const DictationActive(confirmed: '', pending: '', elapsed: Duration.zero, listening: false, interruption: None()),
    );
  }

  Future<String> finish() async {
    final String text = switch (state) {
      final DictationActive active => appendDictation(active.confirmed, active.pending),
      DictationStarting() || DictationBlocked() => _initialText,
    };
    await _recognizer.stop().run();
    await _speech?.cancel();
    return text;
  }

  @override
  Future<void> close() async {
    await _recognizer.stop().run();
    await _speech?.cancel();
    await _clock?.cancel();
    return super.close();
  }
}
