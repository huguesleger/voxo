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
    required this.schoolClass,
    required this.students,
    required this.query,
    required this.writeFailure,
  });

  final SchoolClass schoolClass;
  final List<Student> students;
  final String query;
  final Option<AppFailure> writeFailure;

  StudentsLoaded copyWith({
    SchoolClass? schoolClass,
    List<Student>? students,
    String? query,
    Option<AppFailure>? writeFailure,
  }) => StudentsLoaded(
    schoolClass: schoolClass ?? this.schoolClass,
    students: students ?? this.students,
    query: query ?? this.query,
    writeFailure: writeFailure ?? this.writeFailure,
  );
}

final class StudentsFailed extends StudentsState {
  const StudentsFailed(this.failure);
  final AppFailure failure;
}
