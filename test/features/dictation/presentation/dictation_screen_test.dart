import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/domain/microphone_access.dart';
import 'package:voxo/features/dictation/domain/microphone_permission.dart';
import 'package:voxo/features/dictation/domain/speech_event.dart';
import 'package:voxo/features/dictation/domain/speech_recognizer.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';
import 'package:voxo/features/dictation/presentation/dictation_request.dart';
import 'package:voxo/features/dictation/presentation/dictation_screen.dart';

import '../../../helpers/pump_screen.dart';

final class FakeRecognizer implements SpeechRecognizer {
  int sessions = 0;
  int stops = 0;

  @override
  TaskEither<AppFailure, Unit> prepare() => TaskEither<AppFailure, Unit>.right(unit);

  @override
  Stream<SpeechEvent> listen() {
    sessions++;
    return StreamController<SpeechEvent>().stream;
  }

  @override
  TaskEither<AppFailure, Unit> stop() => TaskEither<AppFailure, Unit>(() async {
    stops++;
    return right(unit);
  });
}

class MockMicrophonePermission extends Mock implements MicrophonePermission {}

MockMicrophonePermission permissionWith(MicrophoneAccess access) {
  final MockMicrophonePermission permission = MockMicrophonePermission();
  when(() => permission.check()).thenReturn(TaskEither<AppFailure, MicrophoneAccess>.right(access));
  when(() => permission.request()).thenReturn(TaskEither<AppFailure, MicrophoneAccess>.right(MicrophoneAccess.granted));
  when(() => permission.openSettings()).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
  return permission;
}

const DictationRequest request = DictationRequest(
  studentName: 'Léa Martin',
  initials: 'LM',
  initialText: '',
  characterLimit: None(),
);

void main() {
  testWidgets('listens only while the button is held and shows the text already written', (
    WidgetTester tester,
  ) async {
    final FakeRecognizer recognizer = FakeRecognizer();
    final DictationCubit cubit = DictationCubit(
      permission: permissionWith(MicrophoneAccess.granted),
      initialText: 'Bon trimestre.',
      recognizer: recognizer,
      ticks: const Stream<void>.empty(),
    );
    await cubit.start();
    await pumpScreen(
      tester,
      BlocProvider<DictationCubit>.value(
        value: cubit,
        child: const DictationScreen(
          request: DictationRequest(
            studentName: 'Léa Martin',
            initials: 'LM',
            initialText: 'Bon trimestre.',
            characterLimit: None(),
          ),
        ),
      ),
    );
    expect(find.text('Léa Martin'), findsOneWidget);
    expect(find.textContaining('Bon trimestre.', findRichText: true), findsOneWidget);
    expect(find.text('Maintenez pour dicter'), findsOneWidget);
    expect(recognizer.sessions, 0);

    final TestGesture gesture = await tester.startGesture(tester.getCenter(find.byType(VxRecordButton)));
    await tester.pump();
    expect(recognizer.sessions, 1);
    expect(find.text('Relâchez pour arrêter'), findsOneWidget);

    await gesture.up();
    await tester.pump();
    expect(recognizer.stops, 1);
    expect(find.text('Maintenez pour dicter'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('keeps a long transcript inside the card, above the waveform', (WidgetTester tester) async {
    final String text = List<String>.filled(30, 'Élève sérieuse et appliquée.').join(' ');
    final DictationCubit cubit = DictationCubit(
      permission: permissionWith(MicrophoneAccess.granted),
      initialText: text,
      recognizer: FakeRecognizer(),
      ticks: const Stream<void>.empty(),
    );
    await cubit.start();
    await pumpScreen(
      tester,
      BlocProvider<DictationCubit>.value(
        value: cubit,
        child: DictationScreen(
          request: DictationRequest(
            studentName: 'Léa Martin',
            initials: 'LM',
            initialText: text,
            characterLimit: const None(),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final Rect card = tester.getRect(find.byType(VxTranscriptCard));
    expect(card.bottom, lessThanOrEqualTo(tester.getRect(find.byType(VxWaveform)).top));
    expect(find.descendant(of: find.byType(VxTranscriptCard), matching: find.byType(Scrollable)), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('explains why the microphone is needed before asking for it', (WidgetTester tester) async {
    final MockMicrophonePermission permission = permissionWith(MicrophoneAccess.askable);
    final DictationCubit cubit = DictationCubit(
      permission: permission,
      recognizer: FakeRecognizer(),
      ticks: const Stream<void>.empty(),
    );
    await cubit.start();
    await pumpScreen(
      tester,
      BlocProvider<DictationCubit>.value(
        value: cubit,
        child: const DictationScreen(request: request),
      ),
    );
    expect(find.text('Autorisez le micro'), findsOneWidget);
    expect(find.text('Uniquement quand vous dictez'), findsOneWidget);
    expect(find.text('Plus tard'), findsOneWidget);
    expect(find.text('Léa Martin'), findsNothing);

    await tester.tap(find.text('Autoriser le micro'));
    await tester.pump();
    verify(() => permission.request()).called(1);
    expect(find.text('Maintenez pour dicter'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('guides to the settings when the microphone is off', (WidgetTester tester) async {
    final MockMicrophonePermission permission = permissionWith(MicrophoneAccess.blocked);
    final DictationCubit cubit = DictationCubit(
      permission: permission,
      recognizer: FakeRecognizer(),
      ticks: const Stream<void>.empty(),
    );
    await cubit.start();
    await pumpScreen(
      tester,
      BlocProvider<DictationCubit>.value(
        value: cubit,
        child: const DictationScreen(request: request),
      ),
    );
    expect(find.text('Le micro est désactivé'), findsOneWidget);
    expect(find.byType(VxNumberedStep), findsNWidgets(3));
    expect(find.textContaining('clavier'), findsNothing);

    await tester.tap(find.text('Ouvrir les Réglages'));
    await tester.pump();
    verify(() => permission.openSettings()).called(1);
    await tester.pumpWidget(const SizedBox());
  });
}
