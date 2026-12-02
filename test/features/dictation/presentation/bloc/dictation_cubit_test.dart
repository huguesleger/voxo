import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/dictation/domain/dictation_failure.dart';
import 'package:voxo/features/dictation/domain/speech_event.dart';
import 'package:voxo/features/dictation/domain/speech_recognizer.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

final class FakeRecognizer implements SpeechRecognizer {
  FakeRecognizer({this.ready = true});

  final bool ready;
  final List<StreamController<SpeechEvent>> sessions = <StreamController<SpeechEvent>>[];
  int stops = 0;

  StreamController<SpeechEvent> get session => sessions.last;

  @override
  TaskEither<AppFailure, Unit> prepare() => ready
      ? TaskEither<AppFailure, Unit>.right(unit)
      : TaskEither<AppFailure, Unit>.left(const SpeechPermissionDenied());

  @override
  Stream<SpeechEvent> listen() {
    final StreamController<SpeechEvent> controller = StreamController<SpeechEvent>();
    sessions.add(controller);
    return controller.stream;
  }

  @override
  TaskEither<AppFailure, Unit> stop() => TaskEither<AppFailure, Unit>(() async {
    stops++;
    return right(unit);
  });
}

void main() {
  late FakeRecognizer recognizer;
  late StreamController<void> ticks;

  setUp(() {
    recognizer = FakeRecognizer();
    ticks = StreamController<void>.broadcast();
  });

  tearDown(() => ticks.close());

  DictationActive active(DictationCubit cubit) => cubit.state as DictationActive;

  test('waits for the button before listening', () async {
    final DictationCubit cubit = DictationCubit(recognizer: recognizer, ticks: ticks.stream);
    await cubit.start();
    expect(active(cubit).listening, isFalse);
    expect(recognizer.sessions, isEmpty);
    ticks.add(null);
    await pumpEventQueue();
    expect(active(cubit).elapsed, Duration.zero);
    await cubit.close();
  });

  test('listens while the button is held, across the pauses of the recognizer', () async {
    final DictationCubit cubit = DictationCubit(recognizer: recognizer, ticks: ticks.stream);
    await cubit.start();
    cubit.hold();
    recognizer.session.add(const SpeechHeard(words: 'léa a fourni', isFinal: false));
    await pumpEventQueue();
    expect(active(cubit).pending, 'léa a fourni');

    recognizer.session.add(const SpeechHeard(words: 'léa a fourni un travail sérieux.', isFinal: true));
    recognizer.session.add(const SpeechEnded());
    await pumpEventQueue();
    expect(recognizer.sessions.length, 2);
    recognizer.session.add(const SpeechHeard(words: 'elle doit participer', isFinal: false));
    ticks.add(null);
    await pumpEventQueue();

    expect(active(cubit).confirmed, 'Léa a fourni un travail sérieux.');
    expect(active(cubit).elapsed, const Duration(seconds: 1));
    expect(await cubit.finish(), 'Léa a fourni un travail sérieux. Elle doit participer');
    await cubit.close();
  });

  test('stops as soon as the button is released and keeps the last words', () async {
    final DictationCubit cubit = DictationCubit(recognizer: recognizer, ticks: ticks.stream);
    await cubit.start();
    cubit.hold();
    recognizer.session.add(const SpeechHeard(words: 'bon trimestre', isFinal: false));
    await pumpEventQueue();
    await cubit.release();
    expect(active(cubit).listening, isFalse);
    expect(recognizer.stops, 1);

    recognizer.session.add(const SpeechHeard(words: 'bon trimestre dans l’ensemble', isFinal: true));
    recognizer.session.add(const SpeechEnded());
    await pumpEventQueue();
    expect(active(cubit).confirmed, 'Bon trimestre dans l’ensemble');
    expect(recognizer.sessions.length, 1);
    ticks.add(null);
    await pumpEventQueue();
    expect(active(cubit).elapsed, Duration.zero);

    cubit.hold();
    expect(recognizer.sessions.length, 2);
    expect(active(cubit).listening, isTrue);
    await cubit.close();
  });

  test('starts from the text already written and adds the dictation to it', () async {
    final DictationCubit cubit = DictationCubit(
      initialText: 'Bon trimestre.',
      recognizer: recognizer,
      ticks: ticks.stream,
    );
    await cubit.start();
    expect(active(cubit).confirmed, 'Bon trimestre.');
    cubit.hold();
    recognizer.session.add(const SpeechHeard(words: 'continue ainsi', isFinal: true));
    await pumpEventQueue();
    expect(await cubit.finish(), 'Bon trimestre. Continue ainsi');
    await cubit.close();
  });

  blocTest<DictationCubit, DictationState>(
    'explains when the microphone is not allowed',
    build: () => DictationCubit(recognizer: FakeRecognizer(ready: false), ticks: ticks.stream),
    act: (DictationCubit cubit) => cubit.start(),
    expect: () => <Matcher>[
      isA<DictationBlocked>().having((DictationBlocked s) => s.failure, 'failure', const SpeechPermissionDenied()),
    ],
  );

  test('stops for good when on-device recognition is not available', () async {
    final DictationCubit cubit = DictationCubit(recognizer: recognizer, ticks: ticks.stream);
    await cubit.start();
    cubit.hold();
    recognizer.session.add(const SpeechFailed(SpeechOnDeviceUnavailable()));
    await pumpEventQueue();
    expect(
      cubit.state,
      isA<DictationBlocked>().having((DictationBlocked s) => s.failure, 'failure', const SpeechOnDeviceUnavailable()),
    );
    expect(recognizer.sessions.length, 1);
    await cubit.close();
  });

  test('keeps the text and waits after a passing interruption', () async {
    final DictationCubit cubit = DictationCubit(recognizer: recognizer, ticks: ticks.stream);
    await cubit.start();
    cubit.hold();
    recognizer.session.add(const SpeechHeard(words: 'élève attentive', isFinal: false));
    recognizer.session.add(const SpeechFailed(SpeechInterrupted()));
    await pumpEventQueue();
    expect(active(cubit).confirmed, 'Élève attentive');
    expect(active(cubit).listening, isFalse);
    expect(active(cubit).interruption, const Some(SpeechInterrupted()));
    await cubit.close();
  });
}
