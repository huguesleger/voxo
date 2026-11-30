import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

abstract interface class AppreciationsRepository {
  Stream<Either<AppFailure, List<Appreciation>>> watchAppreciations(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    Period period,
  );
  TaskEither<AppFailure, Unit> saveAppreciation(
    AccountId teacher,
    SchoolYearId year,
    ClassId schoolClass,
    Appreciation appreciation,
  );
}
