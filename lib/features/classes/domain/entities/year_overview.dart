import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

typedef ClassProgress = ({List<Student> students, Map<StudentId, Appreciation> appreciations});

final class YearOverview {
  const YearOverview({required this.year, required this.classes, required this.progress});

  final SchoolYear year;
  final List<SchoolClass> classes;
  final Map<ClassId, ClassProgress> progress;
}
