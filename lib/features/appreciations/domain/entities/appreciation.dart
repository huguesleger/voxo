import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

final class Appreciation {
  const Appreciation({
    required this.student,
    required this.period,
    required this.text,
    required this.status,
    this.updatedAt = const None(),
  });

  final StudentId student;
  final Period period;
  final String text;
  final AppreciationStatus status;
  final Option<DateTime> updatedAt;
}
