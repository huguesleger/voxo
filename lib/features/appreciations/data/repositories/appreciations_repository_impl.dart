import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/data/data_sources/firestore_appreciations_data_source.dart';
import 'package:voxo/features/appreciations/data/mappers/appreciation_mapper.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

final class AppreciationsRepositoryImpl implements AppreciationsRepository {
  const AppreciationsRepositoryImpl(this._source);

  final FirestoreAppreciationsDataSource _source;

  AppreciationsPath _path(AccountId teacher, SchoolYearId year, ClassId schoolClass) =>
      (teacherId: teacher.value, yearId: year.value, classId: schoolClass.value);

  @override
  Stream<Either<AppFailure, List<Appreciation>>> watchAppreciations(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    Period period,
  ) => _source
      .watchAppreciations(_path(teacher, year, schoolClass), period.name)
      .map(
        (Either<AppFailure, List<AppreciationData>> result) => result.map(
          (List<AppreciationData> items) => <Appreciation>[
            for (final AppreciationData data in items)
              ...firestoreToAppreciation(
                data,
              ).match(() => const <Appreciation>[], (Appreciation appreciation) => <Appreciation>[appreciation]),
          ],
        ),
      );

  @override
  TaskEither<AppFailure, Unit> saveAppreciation(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    Appreciation appreciation,
  ) => _source.save(
    _path(teacher, year, schoolClass),
    appreciationDocumentId(appreciation),
    appreciationToFirestore(appreciation),
  );
}
