import 'package:voxo/features/school_years/domain/entities/period_kind.dart';

enum Period {
  t1(PeriodKind.trimester),
  t2(PeriodKind.trimester),
  t3(PeriodKind.trimester),
  s1(PeriodKind.semester),
  s2(PeriodKind.semester)
  ;

  const Period(this.kind);

  final PeriodKind kind;
}
