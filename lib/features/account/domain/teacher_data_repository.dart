import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

abstract interface class TeacherDataRepository {
  TaskEither<AppFailure, Unit> deleteAll(AccountId teacher);
}
