import 'package:fpdart/fpdart.dart';

import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

abstract interface class AuthRepository {
  TaskEither<AppFailure, Account> signIn(String email, String password);
  TaskEither<AppFailure, Account> register(
    String name,
    String email,
    String password,
  );
  TaskEither<AppFailure, Unit> signOut();
  TaskEither<AppFailure, Unit> reauthenticate(String password);
  TaskEither<AppFailure, Unit> deleteAccount();
  TaskEither<AppFailure, Unit> sendPasswordReset(String email);
  Stream<Option<Account>> watchSession();
}
