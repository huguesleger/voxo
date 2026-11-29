import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;

  setUp(() => repository = MockAuthRepository());

  blocTest<AccountCubit, AccountState>(
    'signs out',
    setUp: () => when(() => repository.signOut()).thenReturn(TaskEither<AppFailure, Unit>.right(unit)),
    build: () => AccountCubit(repository: repository, minimalLoading: Duration.zero),
    act: (AccountCubit cubit) => cubit.signOut(),
    expect: () => <Matcher>[isA<AccountSigningOut>(), isA<AccountIdle>()],
  );

  blocTest<AccountCubit, AccountState>(
    'shows the failure when signing out fails',
    setUp: () => when(() => repository.signOut()).thenReturn(TaskEither<AppFailure, Unit>.left(const UnknownFailure())),
    build: () => AccountCubit(repository: repository, minimalLoading: Duration.zero),
    act: (AccountCubit cubit) => cubit.signOut(),
    expect: () => <Matcher>[isA<AccountSigningOut>(), isA<AccountFailed>()],
  );
}
