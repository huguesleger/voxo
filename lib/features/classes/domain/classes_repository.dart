import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

abstract interface class ClassesRepository {
  Stream<Either<AppFailure, List<SchoolClass>>> watchClasses(AccountId teacher, SchoolYearId year);
  Stream<Either<AppFailure, Option<SchoolClass>>> watchClass(AccountId teacher, SchoolYearId year, ClassId schoolClass);
  TaskEither<AppFailure, Unit> createClass(AccountId teacher, SchoolYearId year, SchoolClassDraft draft);
  TaskEither<AppFailure, Unit> updateClass(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    SchoolClassDraft draft,
  );
  TaskEither<AppFailure, Unit> deleteClass(AccountId teacher, SchoolYearId year, ClassId schoolClass);
}
