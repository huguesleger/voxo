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
  const ClassesLoaded({required this.overview, required this.writeFailure});

  final YearOverview overview;
  final Option<AppFailure> writeFailure;

  SchoolYear get year => overview.year;

  List<SchoolClass> get classes => overview.classes;

  ClassesLoaded copyWith({YearOverview? overview, Option<AppFailure>? writeFailure}) =>
      ClassesLoaded(overview: overview ?? this.overview, writeFailure: writeFailure ?? this.writeFailure);
}

final class ClassesFailed extends ClassesState {
  const ClassesFailed(this.failure);
  final AppFailure failure;
}
