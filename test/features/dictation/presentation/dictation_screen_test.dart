import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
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

void main() {
  testWidgets('listens only while the button is held and shows the text already written', (
    WidgetTester tester,
  ) async {
    final FakeRecognizer recognizer = FakeRecognizer();
    final DictationCubit cubit = DictationCubit(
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
}
