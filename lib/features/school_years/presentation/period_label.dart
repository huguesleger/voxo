import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';

String periodLabel(Period period) => switch (period) {
  Period.t1 => t.schoolYears.t1,
  Period.t2 => t.schoolYears.t2,
  Period.t3 => t.schoolYears.t3,
  Period.s1 => t.schoolYears.s1,
  Period.s2 => t.schoolYears.s2,
};
