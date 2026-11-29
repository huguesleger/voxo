part of 'package:voxo/features/classes/presentation/bloc/classes_cubit.dart';

@immutable
sealed class ClassesState {
  const ClassesState();
}

final class ClassesLoading extends ClassesState {
  const ClassesLoading();
}

final class ClassesWithoutYear extends ClassesState {
  const ClassesWithoutYear();
}

final class ClassesLoaded extends ClassesState {
  const ClassesLoaded({required this.year, required this.classes, required this.writeFailure});

  final SchoolYear year;
  final List<SchoolClass> classes;
  final Option<AppFailure> writeFailure;

  ClassesLoaded copyWith({SchoolYear? year, List<SchoolClass>? classes, Option<AppFailure>? writeFailure}) =>
      ClassesLoaded(
        year: year ?? this.year,
        classes: classes ?? this.classes,
        writeFailure: writeFailure ?? this.writeFailure,
      );
}

final class ClassesFailed extends ClassesState {
  const ClassesFailed(this.failure);
  final AppFailure failure;
}
