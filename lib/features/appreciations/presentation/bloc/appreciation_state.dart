part of 'package:voxo/features/appreciations/presentation/bloc/appreciation_cubit.dart';

@immutable
sealed class AppreciationState {
  const AppreciationState();
}

final class AppreciationLoading extends AppreciationState {
  const AppreciationLoading();
}

final class AppreciationMissing extends AppreciationState {
  const AppreciationMissing();
}

final class AppreciationEditing extends AppreciationState {
  const AppreciationEditing({
    required this.year,
    required this.schoolClass,
    required this.students,
    required this.saved,
    required this.current,
    required this.text,
    required this.writeFailure,
  });

  final SchoolYear year;
  final SchoolClass schoolClass;
  final List<Student> students;
  final Map<StudentId, Appreciation> saved;
  final Student current;
  final String text;
  final Option<AppFailure> writeFailure;

  AppreciationEditing copyWith({
    SchoolYear? year,
    SchoolClass? schoolClass,
    List<Student>? students,
    Map<StudentId, Appreciation>? saved,
    Student? current,
    String? text,
    Option<AppFailure>? writeFailure,
  }) => AppreciationEditing(
    year: year ?? this.year,
    schoolClass: schoolClass ?? this.schoolClass,
    students: students ?? this.students,
    saved: saved ?? this.saved,
    current: current ?? this.current,
    text: text ?? this.text,
    writeFailure: writeFailure ?? this.writeFailure,
  );
}

final class AppreciationFailed extends AppreciationState {
  const AppreciationFailed(this.failure);
  final AppFailure failure;
}
