import 'package:fpdart/fpdart.dart';

import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/data/mappers/account_mapper.dart';
import 'package:voxo/features/auth/data/data_sources/firebase_auth_data_source.dart';

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._source);

  final FirebaseAuthDataSource _source;

  @override
  TaskEither<AppFailure, Account> signIn(String email, String password) =>
      _source.signIn(email, password).map(firebaseUserToAccount);

  @override
  TaskEither<AppFailure, Account> register(
    String name,
    String email,
    String password,
  ) => _source.register(name, email, password).map(firebaseUserToAccount);

  @override
  TaskEither<AppFailure, Unit> signOut() => _source.signOut();

  @override
  TaskEither<AppFailure, Unit> reauthenticate(String password) => _source.reauthenticate(password);

  @override
  TaskEither<AppFailure, Unit> deleteAccount() => _source.deleteAccount();

  @override
  TaskEither<AppFailure, Unit> sendPasswordReset(String email) => _source.sendPasswordReset(email);

  @override
  Stream<Option<Account>> watchSession() => _source.watchUser().map((user) => user.map(firebaseUserToAccount));
}
