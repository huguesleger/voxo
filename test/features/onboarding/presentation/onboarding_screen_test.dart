import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/router/route_paths.dart';
import 'package:voxo/features/onboarding/domain/onboarding_repository.dart';

import '../../../helpers/pump_app.dart';

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

void main() {
  late MockOnboardingRepository repository;

  setUp(() {
    repository = MockOnboardingRepository();
    when(() => repository.complete()).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    getIt.registerSingleton<OnboardingRepository>(repository);
  });

  tearDown(getIt.reset);

  testWidgets('goes through the three steps with the button', (WidgetTester tester) async {
    await pumpApp(tester, location: onboardingPath);
    expect(find.text('ÉTAPE 1 SUR 3'), findsOneWidget);
    expect(find.text('Dictez'), findsOneWidget);
    expect(find.text('Passer'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Relisez'), findsOneWidget);

    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Exportez'), findsOneWidget);
    expect(find.text('Créer mon compte'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
    expect(find.text('Passer'), findsNothing);
    expect(find.text('Suivant'), findsNothing);
  });

  testWidgets('keeps the main button at the same place on every page', (WidgetTester tester) async {
    await pumpApp(tester, location: onboardingPath);
    final double first = tester.getTopLeft(find.byType(FilledButton)).dy;
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(FilledButton)).dy, first);
  });

  testWidgets('turns the page with a swipe', (WidgetTester tester) async {
    await pumpApp(tester, location: onboardingPath);
    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('ÉTAPE 2 SUR 3'), findsOneWidget);
  });

  testWidgets('skips to the welcome screen and remembers it', (WidgetTester tester) async {
    await pumpApp(tester, location: onboardingPath);
    await tester.tap(find.text('Passer'));
    await tester.pumpAndSettle();
    verify(() => repository.complete()).called(1);
    expect(find.text('Commencer'), findsOneWidget);
  });
}
