import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/presentation/bloc/forgot_password_cubit.dart';
import 'package:voxo/features/auth/presentation/forgot_password_screen.dart';

import '../../../helpers/pump_screen.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  testWidgets('asks for the e-mail, then confirms that the link is sent', (WidgetTester tester) async {
    final MockAuthRepository repository = MockAuthRepository();
    when(() => repository.sendPasswordReset(any())).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    await pumpScreen(
      tester,
      BlocProvider<ForgotPasswordCubit>(
        create: (_) => ForgotPasswordCubit(repository: repository, ticks: const Stream<void>.empty()),
        child: const ForgotPasswordScreen(),
      ),
    );
    expect(find.text('Mot de passe oublié ?'), findsOneWidget);
    expect(find.text('Adresse e-mail'), findsOneWidget);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Envoyer le lien')).onPressed, isNull);
    expect(find.text('Se connecter'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'claire@example.test');
    await tester.pump();
    await tester.tap(find.text('Envoyer le lien'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Vérifiez vos e-mails'), findsOneWidget);
    expect(find.textContaining('claire@example.test', findRichText: true), findsOneWidget);
    expect(
      find.text('Rien reçu d’ici quelques minutes ? Pensez à regarder dans les courriers indésirables.'),
      findsOneWidget,
    );
    expect(find.text('Retour à la connexion'), findsOneWidget);
    expect(tester.widget<OutlinedButton>(find.byType(OutlinedButton)).onPressed, isNull);
    expect(find.textContaining('1:00', findRichText: true), findsOneWidget);
  });
}
