import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/classes/domain/classes_repository.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/students_repository.dart';

part 'package:voxo/features/students/presentation/bloc/students_state.dart';

final class StudentsCubit extends SafeCubit<StudentsState> {
  StudentsCubit({
    required AccountId teacher,
    required SchoolYearId year,
    required ClassId schoolClass,
    ClassesRepository? classes,
    StudentsRepository? students,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _year = year,
       _class = schoolClass,
       _classes = classes ?? getIt.get<ClassesRepository>(),
       _students = students ?? getIt.get<StudentsRepository>(),
       _minimalLoading = minimalLoading ?? VxSkeletonizer.minDuration,
       super(const StudentsLoading());

  final AccountId _teacher;
  final SchoolYearId _year;
  final ClassId _class;
  final ClassesRepository _classes;
  final StudentsRepository _students;
  final Duration _minimalLoading;
  StreamSubscription<Either<AppFailure, (Option<SchoolClass>, List<Student>)>>? _subscription;

  void watch() {
    unawaited(_subscription?.cancel());
    emit(const StudentsLoading());
    _subscription = Stream<void>.fromFuture(Future<void>.delayed(_minimalLoading))
        .asyncExpand(
          (_) => combineLatestEither(
            _classes.watchClass(_teacher, _year, _class),
            _students.watchStudents(_teacher, _year, _class),
          ),
        )
        .listen(
          (Either<AppFailure, (Option<SchoolClass>, List<Student>)> result) => emit(
            result.match<StudentsState>(
              StudentsFailed.new,
              ((Option<SchoolClass>, List<Student>) loaded) => loaded.$1.match(
                () => const StudentsMissing(),
                (SchoolClass schoolClass) => switch (state) {
                  final StudentsLoaded current => current.copyWith(schoolClass: schoolClass, students: loaded.$2),
                  StudentsLoading() || StudentsMissing() || StudentsFailed() => StudentsLoaded(
                    schoolClass: schoolClass,
                    students: loaded.$2,
                    query: '',
                    writeFailure: const None(),
                  ),
                },
              ),
            ),
          ),
        );
  }

  void search(String query) => switch (state) {
    final StudentsLoaded loaded => emit(loaded.copyWith(query: query)),
    StudentsLoading() || StudentsMissing() || StudentsFailed() => null,
  };

  Future<void> addStudent(StudentDraft draft) => _write(_students.addStudent(_teacher, _year, _class, draft));

  Future<void> updateStudent(StudentId student, StudentDraft draft) =>
      _write(_students.updateStudent(_teacher, _year, _class, student, draft));

  Future<void> archive(StudentId student) =>
      _write(_students.setArchived(_teacher, _year, _class, student, archived: true));

  Future<void> restore(StudentId student) =>
      _write(_students.setArchived(_teacher, _year, _class, student, archived: false));

  Future<void> _write(TaskEither<AppFailure, Unit> operation) => operation
      .match<Option<AppFailure>>(Some.new, (_) => const None())
      .map(
        (Option<AppFailure> failure) => switch (state) {
          final StudentsLoaded loaded => emit(loaded.copyWith(writeFailure: failure)),
          StudentsLoading() || StudentsMissing() || StudentsFailed() => null,
        },
      )
      .run();

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
