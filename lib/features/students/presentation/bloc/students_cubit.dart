import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/appreciations_repository.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/domain/school_year_repository.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/students_repository.dart';
import 'package:voxo/features/students/presentation/bloc/students_filter.dart';

part 'package:voxo/features/students/presentation/bloc/students_state.dart';

typedef _ClassData = ((Option<SchoolClass>, List<Student>), List<Appreciation>);

final class StudentsCubit extends SafeCubit<StudentsState> {
  StudentsCubit({
    required AccountId teacher,
    required SchoolYearId year,
    required ClassId schoolClass,
    SchoolYearRepository? years,
    ClassesRepository? classes,
    StudentsRepository? students,
    AppreciationsRepository? appreciations,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _year = year,
       _class = schoolClass,
       _years = years ?? getIt.get<SchoolYearRepository>(),
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _students = students ?? getIt.get<StudentsRepository>(),
       _appreciations = appreciations ?? getIt.get<AppreciationsRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       super(const StudentsLoading());

  final AccountId _teacher;
  final SchoolYearId _year;
  final ClassId _class;
  final SchoolYearRepository _years;
  final ClassesRepository _classes;
  final StudentsRepository _students;
  final AppreciationsRepository _appreciations;
  final Duration _minimalLoading;
  StreamSubscription<Either<AppFailure, List<SchoolYear>>>? _yearSubscription;
  StreamSubscription<Either<AppFailure, _ClassData>>? _dataSubscription;
  Option<SchoolYear> _currentYear = const None();

  void watch() {
    unawaited(_yearSubscription?.cancel());
    emit(const StudentsLoading());
    _yearSubscription = Stream<void>.fromFuture(
      Future<void>.delayed(_minimalLoading),
    ).asyncExpand((_) => _years.watchYears(_teacher)).listen(_followYears);
  }

  void _followYears(Either<AppFailure, List<SchoolYear>> result) => result.match(
    (AppFailure failure) => emit(StudentsFailed(failure)),
    (List<SchoolYear> years) => yearById(years, _year).match(() => emit(const StudentsMissing()), (SchoolYear year) {
      final bool samePeriod = _currentYear.match(
        () => false,
        (SchoolYear current) => current.activePeriod == year.activePeriod,
      );
      _currentYear = Some(year);
      if (state case final StudentsLoaded loaded) emit(loaded.copyWith(year: year));
      if (!samePeriod) _watchClass(year);
    }),
  );

  void _watchClass(SchoolYear year) {
    unawaited(_dataSubscription?.cancel());
    _dataSubscription =
        combineLatestEither(
          combineLatestEither(
            _classes.watchClass(_teacher, _year, _class),
            _students.watchStudents(_teacher, _year, _class),
          ),
          _appreciations.watchAppreciations(_teacher, _year, _class, year.activePeriod),
        ).listen(
          (Either<AppFailure, _ClassData> result) => switch (state) {
            StudentsDeletingClass() || StudentsClassDeleted() => null,
            StudentsLoading() || StudentsMissing() || StudentsLoaded() || StudentsFailed() => emit(
              result.match(StudentsFailed.new, (_ClassData data) => _loaded(year, data)),
            ),
          },
        );
  }

  StudentsState _loaded(SchoolYear year, _ClassData data) {
    final ((Option<SchoolClass> found, List<Student> students), List<Appreciation> list) = data;
    return found.match(
      () => const StudentsMissing(),
      (SchoolClass schoolClass) => switch (state) {
        final StudentsLoaded current => current.copyWith(
          year: year,
          schoolClass: schoolClass,
          students: students,
          appreciations: appreciationsByStudent(list),
        ),
        StudentsLoading() ||
        StudentsMissing() ||
        StudentsFailed() ||
        StudentsDeletingClass() ||
        StudentsClassDeleted() => StudentsLoaded(
          year: year,
          schoolClass: schoolClass,
          students: students,
          appreciations: appreciationsByStudent(list),
          query: '',
          filter: StudentsFilter.all,
          writeFailure: const None(),
        ),
      },
    );
  }

  void filter(StudentsFilter filter) => switch (state) {
    final StudentsLoaded loaded => emit(loaded.copyWith(filter: filter)),
    StudentsLoading() ||
    StudentsMissing() ||
    StudentsFailed() ||
    StudentsDeletingClass() ||
    StudentsClassDeleted() => null,
  };

  void search(String query) => switch (state) {
    final StudentsLoaded loaded => emit(loaded.copyWith(query: query)),
    StudentsLoading() ||
    StudentsMissing() ||
    StudentsFailed() ||
    StudentsDeletingClass() ||
    StudentsClassDeleted() => null,
  };

  Future<void> addStudent(StudentDraft draft) => _write(_students.addStudent(_teacher, _year, _class, draft));

  Future<void> updateStudent(StudentId student, StudentDraft draft) =>
      _write(_students.updateStudent(_teacher, _year, _class, student, draft));

  Future<void> archive(StudentId student) =>
      _write(_students.setArchived(_teacher, _year, _class, student, archived: true));

  Future<void> restore(StudentId student) =>
      _write(_students.setArchived(_teacher, _year, _class, student, archived: false));

  Future<void> deleteStudent(StudentId student) => _write(_students.deleteStudent(_teacher, _year, _class, student));

  Future<void> updateClass(SchoolClassDraft draft) => _write(_classes.updateClass(_teacher, _year, _class, draft));

  Future<void> deleteClass() => switch (state) {
    final StudentsLoaded loaded => _deleteClass(loaded),
    StudentsLoading() ||
    StudentsMissing() ||
    StudentsFailed() ||
    StudentsDeletingClass() ||
    StudentsClassDeleted() => Future<void>.value(),
  };

  Future<void> _deleteClass(StudentsLoaded loaded) {
    emit(StudentsDeletingClass(loaded));
    return _classes
        .deleteClass(_teacher, _year, _class)
        .withMinimalDelay(_minimalLoading)
        .match<Option<AppFailure>>(Some.new, (_) => const None())
        .map(
          (Option<AppFailure> failure) => failure.match(() => emit(const StudentsClassDeleted()), (AppFailure failure) {
            emit(loaded.copyWith(writeFailure: Some(failure)));
            _currentYear.match(() {}, _watchClass);
          }),
        )
        .run();
  }

  Future<void> _write(TaskEither<AppFailure, Unit> operation) => operation
      .match<Option<AppFailure>>(Some.new, (_) => const None())
      .map(
        (Option<AppFailure> failure) => switch (state) {
          final StudentsLoaded loaded => emit(loaded.copyWith(writeFailure: failure)),
          StudentsLoading() ||
          StudentsMissing() ||
          StudentsFailed() ||
          StudentsDeletingClass() ||
          StudentsClassDeleted() => null,
        },
      )
      .run();

  @override
  Future<void> close() async {
    await _yearSubscription?.cancel();
    await _dataSubscription?.cancel();
    return super.close();
  }
}
