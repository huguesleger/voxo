part of 'package:voxo/features/students/presentation/bloc/students_cubit.dart';

@immutable
sealed class StudentsState {
  const StudentsState();
}

final class StudentsLoading extends StudentsState {
  const StudentsLoading();
}

final class StudentsMissing extends StudentsState {
  const StudentsMissing();
}

final class StudentsLoaded extends StudentsState {
  const StudentsLoaded({
    required this.year,
    required this.schoolClass,
    required this.students,
    required this.appreciations,
    required this.query,
    required this.filter,
    required this.writeFailure,
  });

  final SchoolYear year;
  final SchoolClass schoolClass;
  final List<Student> students;
  final Map<StudentId, Appreciation> appreciations;
  final String query;
  final StudentsFilter filter;
  final Option<AppFailure> writeFailure;

  StudentsLoaded copyWith({
    SchoolYear? year,
    SchoolClass? schoolClass,
    List<Student>? students,
    Map<StudentId, Appreciation>? appreciations,
    String? query,
    StudentsFilter? filter,
    Option<AppFailure>? writeFailure,
  }) => StudentsLoaded(
    year: year ?? this.year,
    schoolClass: schoolClass ?? this.schoolClass,
    students: students ?? this.students,
    appreciations: appreciations ?? this.appreciations,
    query: query ?? this.query,
    filter: filter ?? this.filter,
    writeFailure: writeFailure ?? this.writeFailure,
  );
}

final class StudentsDeletingClass extends StudentsState {
  const StudentsDeletingClass(this.previous);
  final StudentsLoaded previous;
}

final class StudentsClassDeleted extends StudentsState {
  const StudentsClassDeleted();
}

final class StudentsFailed extends StudentsState {
  const StudentsFailed(this.failure);
  final AppFailure failure;
}
