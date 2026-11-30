import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/account/data/data_sources/firestore_teacher_data_source.dart';
import 'package:voxo/features/account/domain/teacher_data_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

final class TeacherDataRepositoryImpl implements TeacherDataRepository {
  const TeacherDataRepositoryImpl(this._source);

  final FirestoreTeacherDataSource _source;

  @override
  TaskEither<AppFailure, Unit> deleteAll(AccountId teacher) => _source.deleteAll(teacher.value);
}
