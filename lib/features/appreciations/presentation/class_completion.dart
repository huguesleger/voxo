import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

final class ClassCompletion {
  const ClassCompletion({
    required this.year,
    required this.schoolClass,
    required this.className,
    required this.period,
    required this.written,
  });

  final SchoolYearId year;
  final ClassId schoolClass;
  final String className;
  final Period period;
  final int written;
}
