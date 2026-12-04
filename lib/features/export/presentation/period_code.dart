import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';

String periodCode(Period period) => switch (period) {
  Period.t1 => t.export.periodT1,
  Period.t2 => t.export.periodT2,
  Period.t3 => t.export.periodT3,
  Period.s1 => t.export.periodS1,
  Period.s2 => t.export.periodS2,
};
