import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/domain/app_version.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/domain/teacher_data_repository.dart';
import 'package:voxo/features/account/presentation/account_screen.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

import '../../../helpers/pump_screen.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockTeacherDataRepository extends Mock implements TeacherDataRepository {}

void main() {
  late MockAuthRepository repository;
  late MockTeacherDataRepository teacherData;

  Future<void> pumpAccount(WidgetTester tester, {Stream<Option<Account>>? sessions}) async {
    repository = MockAuthRepository();
    teacherData = MockTeacherDataRepository();
    when(() => repository.watchSession()).thenAnswer(
      (_) =>
          sessions ??
          Stream<Option<Account>>.value(
            const Some(Account(id: AccountId('claire'), email: 'claire@example.test', name: Some('Claire Dupont'))),
          ),
    );
    final SessionCubit session = SessionCubit(authRepository: repository);
    addTearDown(session.close);

    await pumpScreen(
      tester,
      MultiBlocProvider(
        providers: <BlocProvider<dynamic>>[
          BlocProvider<SessionCubit>.value(value: session),
          BlocProvider<AccountCubit>(
            create: (_) => AccountCubit(
              teacher: const AccountId('claire'),
              repository: repository,
              teacherData: teacherData,
              minimalLoading: Duration.zero,
            ),
          ),
        ],
        child: const AccountScreen(version: AppVersion('1.0.0')),
      ),
    );
  }

  testWidgets('shows the signed in teacher and the account actions', (WidgetTester tester) async {
    await pumpAccount(tester);
    expect(find.text('Claire Dupont'), findsOneWidget);
    expect(find.text('claire@example.test'), findsOneWidget);
    expect(find.text('CD'), findsOneWidget);
    expect(find.text('Se déconnecter'), findsOneWidget);
    expect(find.text('Supprimer mon compte'), findsOneWidget);
    expect(find.text('Vos données restent enregistrées'), findsOneWidget);
    expect(find.text('Voxo · version 1.0.0'), findsOneWidget);
  });

  testWidgets('shows a skeleton of the profile while the session is unknown', (WidgetTester tester) async {
    await pumpAccount(tester, sessions: const Stream<Option<Account>>.empty());
    expect(find.byType(VxSkeletonizer), findsOneWidget);
    expect(find.text('Claire Dupont'), findsNothing);
    expect(find.text('Se déconnecter'), findsOneWidget);
  });

  testWidgets('asks the password before deleting the account', (WidgetTester tester) async {
    await pumpAccount(tester);
    when(() => repository.reauthenticate('secret')).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    when(() => teacherData.deleteAll(const AccountId('claire'))).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    when(() => repository.deleteAccount()).thenReturn(TaskEither<AppFailure, Unit>.right(unit));

    await tester.tap(find.text('Supprimer mon compte'));
    await tester.pumpAndSettle();
    final Finder confirm = find.widgetWithText(FilledButton, 'Supprimer définitivement');
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'secret');
    await tester.pump();
    await tester.tap(confirm);
    await tester.pumpAndSettle();

    verify(() => repository.reauthenticate('secret')).called(1);
    verify(() => teacherData.deleteAll(const AccountId('claire'))).called(1);
    verify(() => repository.deleteAccount()).called(1);
  });

  testWidgets('cancels without deleting anything', (WidgetTester tester) async {
    await pumpAccount(tester);
    await tester.tap(find.text('Supprimer mon compte'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(find.text('Supprimer définitivement'), findsNothing);
    verifyNever(() => repository.reauthenticate(any()));
  });
}
