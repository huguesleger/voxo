import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/school_years/data/data_sources/firestore_school_year_data_source.dart';
import 'package:voxo/features/school_years/data/mappers/school_year_mapper.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/entities/school_year_draft.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';

final class SchoolYearRepositoryImpl implements SchoolYearRepository {
  const SchoolYearRepositoryImpl(this._source);

  final FirestoreSchoolYearDataSource _source;

  @override
  Stream<Either<AppFailure, List<SchoolYear>>> watchYears(AccountId teacher) => _source
      .watchYears(teacher.value)
      .map(
        (Either<AppFailure, List<SchoolYearSnapshot>> result) => result.map(
          (List<SchoolYearSnapshot> years) => <SchoolYear>[
            for (final SchoolYearSnapshot year in years)
              ...firestoreToSchoolYear(
                year.id,
                year.data,
              ).match(() => const <SchoolYear>[], (SchoolYear year) => <SchoolYear>[year]),
          ],
        ),
      );

  @override
  TaskEither<AppFailure, Unit> createYear(AccountId teacher, SchoolYearDraft draft) =>
      _source.createYear(teacher.value, draft.label, schoolYearDraftToFirestore(draft));

  @override
  TaskEither<AppFailure, Unit> setActivePeriod(AccountId teacher, SchoolYearId year, Period period) =>
      _source.setActivePeriod(teacher.value, year.value, period.name);
}
