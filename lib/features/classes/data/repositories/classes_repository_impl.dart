import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/data/data_sources/firestore_classes_data_source.dart';
import 'package:voxo/features/classes/data/mappers/school_class_mapper.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

final class ClassesRepositoryImpl implements ClassesRepository {
  const ClassesRepositoryImpl(this._source);

  final FirestoreClassesDataSource _source;

  @override
  Stream<Either<AppFailure, List<SchoolClass>>> watchClasses(AccountId teacher, SchoolYearId year) => _source
      .watchClasses(teacher.value, year.value)
      .map(
        (Either<AppFailure, List<SchoolClassSnapshot>> result) => result.map(
          (List<SchoolClassSnapshot> classes) => <SchoolClass>[
            for (final SchoolClassSnapshot schoolClass in classes)
              firestoreToSchoolClass(schoolClass.id, schoolClass.data),
          ],
        ),
      );

  @override
  Stream<Either<AppFailure, Option<SchoolClass>>> watchClass(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
  ) => _source
      .watchClass(teacher.value, year.value, schoolClass.value)
      .map(
        (Either<AppFailure, Option<SchoolClassSnapshot>> result) => result.map(
          (Option<SchoolClassSnapshot> found) =>
              found.map((SchoolClassSnapshot snapshot) => firestoreToSchoolClass(snapshot.id, snapshot.data)),
        ),
      );

  @override
  TaskEither<AppFailure, Unit> createClass(AccountId teacher, SchoolYearId year, SchoolClassDraft draft) =>
      _source.createClass(teacher.value, year.value, schoolClassDraftToFirestore(draft));

  @override
  TaskEither<AppFailure, Unit> updateClass(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    SchoolClassDraft draft,
  ) => _source.updateClass(teacher.value, year.value, schoolClass.value, schoolClassDraftToFirestore(draft));

  @override
  TaskEither<AppFailure, Unit> deleteClass(AccountId teacher, SchoolYearId year, ClassId schoolClass) =>
      _source.deleteClass(teacher.value, year.value, schoolClass.value);
}
