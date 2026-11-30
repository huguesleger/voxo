import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/account/domain/account_failure.dart';
import 'package:voxo/features/account/domain/teacher_data_repository.dart';
import 'package:voxo/features/account/presentation/bloc/account_cubit.dart';
import 'package:voxo/features/auth/domain/auth_failure.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockTeacherDataRepository extends Mock implements TeacherDataRepository {}

void main() {
  const AccountId teacher = AccountId('claire');
  late MockAuthRepository repository;
  late MockTeacherDataRepository teacherData;

  setUp(() {
    repository = MockAuthRepository();
    teacherData = MockTeacherDataRepository();
  });

  AccountCubit build() =>
      AccountCubit(teacher: teacher, repository: repository, teacherData: teacherData, minimalLoading: Duration.zero);

  blocTest<AccountCubit, AccountState>(
    'signs out',
    setUp: () => when(() => repository.signOut()).thenReturn(TaskEither<AppFailure, Unit>.right(unit)),
    build: build,
    act: (AccountCubit cubit) => cubit.signOut(),
    expect: () => <Matcher>[isA<AccountSigningOut>(), isA<AccountIdle>()],
  );

  blocTest<AccountCubit, AccountState>(
    'shows the failure when signing out fails',
    setUp: () => when(() => repository.signOut()).thenReturn(TaskEither<AppFailure, Unit>.left(const UnknownFailure())),
    build: build,
    act: (AccountCubit cubit) => cubit.signOut(),
    expect: () => <Matcher>[isA<AccountSigningOut>(), isA<AccountFailed>()],
  );

  blocTest<AccountCubit, AccountState>(
    'checks the password, deletes the data then the account',
    setUp: () {
      when(() => repository.reauthenticate('secret')).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
      when(() => teacherData.deleteAll(teacher)).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
      when(() => repository.deleteAccount()).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
    },
    build: build,
    act: (AccountCubit cubit) => cubit.deleteAccount('secret'),
    expect: () => <Matcher>[isA<AccountDeleting>(), isA<AccountIdle>()],
    verify: (_) => verifyInOrder(<void Function()>[
      () => repository.reauthenticate('secret'),
      () => teacherData.deleteAll(teacher),
      () => repository.deleteAccount(),
    ]),
  );

  blocTest<AccountCubit, AccountState>(
    'deletes nothing when the password is wrong',
    setUp: () => when(
      () => repository.reauthenticate('wrong'),
    ).thenReturn(TaskEither<AppFailure, Unit>.left(const InvalidCredentials())),
    build: build,
    act: (AccountCubit cubit) => cubit.deleteAccount('wrong'),
    expect: () => <Matcher>[
      isA<AccountDeleting>(),
      isA<AccountFailed>().having((AccountFailed s) => s.failure, 'failure', const InvalidCredentials()),
    ],
    verify: (_) {
      verifyNever(() => teacherData.deleteAll(any()));
      verifyNever(() => repository.deleteAccount());
    },
  );

  blocTest<AccountCubit, AccountState>(
    'keeps the account when the data could not be deleted',
    setUp: () {
      when(() => repository.reauthenticate('secret')).thenReturn(TaskEither<AppFailure, Unit>.right(unit));
      when(
        () => teacherData.deleteAll(teacher),
      ).thenReturn(TaskEither<AppFailure, Unit>.left(const AccountDataDeletionFailure()));
    },
    build: build,
    act: (AccountCubit cubit) => cubit.deleteAccount('secret'),
    expect: () => <Matcher>[
      isA<AccountDeleting>(),
      isA<AccountFailed>().having((AccountFailed s) => s.failure, 'failure', const AccountDataDeletionFailure()),
    ],
    verify: (_) => verifyNever(() => repository.deleteAccount()),
  );
}
