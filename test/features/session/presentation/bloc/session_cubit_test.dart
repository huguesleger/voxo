import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  const Account account = Account(id: AccountId('claire'), email: 'claire@example.test', name: None());
  late MockAuthRepository repository;
  late StreamController<Option<Account>> accounts;

  setUp(() {
    repository = MockAuthRepository();
    accounts = StreamController<Option<Account>>();
    when(() => repository.watchSession()).thenAnswer((_) => accounts.stream);
  });

  tearDown(() => accounts.close());

  blocTest<SessionCubit, SessionState>(
    'follows the account of the session',
    build: () => SessionCubit(authRepository: repository),
    act: (_) async {
      accounts.add(const Some(account));
      await pumpEventQueue();
      accounts.add(const None());
    },
    expect: () => <Matcher>[isA<SignedIn>(), isA<SignedOut>()],
  );
}
