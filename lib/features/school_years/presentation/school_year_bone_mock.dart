import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/period_kind.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

const SchoolYear schoolYearBoneMock = SchoolYear(
  id: SchoolYearId('bone'),
  label: '2026-2027',
  periodKind: PeriodKind.trimester,
  characterLimit: None(),
  activePeriod: Period.t1,
);
