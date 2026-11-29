import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/entities/school_year_draft.dart';

abstract interface class SchoolYearRepository {
  Stream<Either<AppFailure, List<SchoolYear>>> watchYears(AccountId teacher);
  TaskEither<AppFailure, Unit> createYear(AccountId teacher, SchoolYearDraft draft);
  TaskEither<AppFailure, Unit> setActivePeriod(AccountId teacher, SchoolYearId year, Period period);
}
