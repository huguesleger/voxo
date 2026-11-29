import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/features/account/presentation/account_screen.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

import '../../../helpers/pump_screen.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  testWidgets('shows the signed in teacher and the sign out action', (WidgetTester tester) async {
    final MockAuthRepository repository = MockAuthRepository();
    when(() => repository.watchSession()).thenAnswer(
      (_) => Stream<Option<Account>>.value(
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
          BlocProvider<AccountCubit>(create: (_) => AccountCubit(repository: repository)),
        ],
        child: const AccountScreen(),
      ),
    );

    expect(find.text('Claire Dupont'), findsOneWidget);
    expect(find.text('claire@example.test'), findsOneWidget);
    expect(find.text('CD'), findsOneWidget);
    expect(find.text('Se déconnecter'), findsOneWidget);
  });
}
