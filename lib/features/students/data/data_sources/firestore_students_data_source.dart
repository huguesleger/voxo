import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/core/firebase/firestore_write.dart';
import 'package:voxo/features/students/data/mappers/student_mapper.dart';
import 'package:voxo/features/students/domain/students_failure.dart';

typedef StudentSnapshot = ({String id, StudentData data});
typedef ClassPath = ({String teacherId, String yearId, String classId});

final class FirestoreStudentsDataSource {
  FirestoreStudentsDataSource(this._connection);

  static const int _batchSize = 400;

  final FirebaseConnection _connection;

  Stream<Either<AppFailure, List<StudentSnapshot>>> watchStudents(ClassPath path) => _connection.isConfigured
      ? Stream<FirebaseFirestore>.fromFuture(_connection.firestore)
            .asyncExpand((FirebaseFirestore firestore) => _students(firestore, path).snapshots())
            .map(
              (QuerySnapshot<StudentData> snapshot) =>
                  Either<AppFailure, List<StudentSnapshot>>.right(<StudentSnapshot>[
                    for (final QueryDocumentSnapshot<StudentData> document in snapshot.docs)
                      (id: document.id, data: document.data()),
                  ]),
            )
            .transform(
              StreamTransformer<
                Either<AppFailure, List<StudentSnapshot>>,
                Either<AppFailure, List<StudentSnapshot>>
              >.fromHandlers(
                handleError:
                    (Object error, StackTrace stack, EventSink<Either<AppFailure, List<StudentSnapshot>>> sink) {
                      log('watch', name: 'voxo.students', stackTrace: stack);
                      sink.add(Either<AppFailure, List<StudentSnapshot>>.left(_failure(error)));
                    },
              ),
            )
      : Stream<Either<AppFailure, List<StudentSnapshot>>>.value(
          Either<AppFailure, List<StudentSnapshot>>.left(const StudentsUnavailable()),
        );

  TaskEither<AppFailure, Unit> addStudent(ClassPath path, StudentData data) =>
      _perform((FirebaseFirestore firestore) async {
        await _students(
          firestore,
          path,
        ).add(<String, Object?>{...data, 'archived': false, 'createdAt': FieldValue.serverTimestamp()});
        return unit;
      });

  TaskEither<AppFailure, Unit> addStudents(ClassPath path, List<StudentData> students) =>
      _perform((FirebaseFirestore firestore) async {
        final CollectionReference<StudentData> collection = _students(firestore, path);
        final List<Future<void>> commits = <Future<void>>[
          for (int start = 0; start < students.length; start += _batchSize)
            students
                .skip(start)
                .take(_batchSize)
                .fold(
                  firestore.batch(),
                  (WriteBatch batch, StudentData data) => batch
                    ..set(collection.doc(), <String, Object?>{
                      ...data,
                      'archived': false,
                      'createdAt': FieldValue.serverTimestamp(),
                    }),
                )
                .commit(),
        ];
        await confirmedOrQueued(Future.wait(commits));
        return unit;
      });

  TaskEither<AppFailure, Unit> updateStudent(ClassPath path, String studentId, StudentData data) =>
      _perform((FirebaseFirestore firestore) async {
        await _students(firestore, path).doc(studentId).update(data);
        return unit;
      });

  TaskEither<AppFailure, Unit> deleteStudent(ClassPath path, String studentId) =>
      _perform((FirebaseFirestore firestore) async {
        final QuerySnapshot<Map<String, dynamic>> appreciations = await _class(
          firestore,
          path,
        ).collection('appreciations').where('studentId', isEqualTo: studentId).get();
        final WriteBatch batch = appreciations.docs.fold(
          firestore.batch(),
          (WriteBatch batch, QueryDocumentSnapshot<Map<String, dynamic>> document) => batch..delete(document.reference),
        )..delete(_students(firestore, path).doc(studentId));
        await batch.commit();
        return unit;
      });

  DocumentReference<Map<String, dynamic>> _class(FirebaseFirestore firestore, ClassPath path) => firestore
      .collection('teachers')
      .doc(path.teacherId)
      .collection('schoolYears')
      .doc(path.yearId)
      .collection('classes')
      .doc(path.classId);

  CollectionReference<StudentData> _students(FirebaseFirestore firestore, ClassPath path) =>
      _class(firestore, path).collection('students');

  TaskEither<AppFailure, T> _perform<T>(Future<T> Function(FirebaseFirestore) action) => _connection.isConfigured
      ? TaskEither<AppFailure, T>.tryCatch(() async => action(await _connection.firestore), (
          Object error,
          StackTrace stack,
        ) {
          log('write', name: 'voxo.students', stackTrace: stack);
          return _failure(error);
        })
      : TaskEither<AppFailure, T>.left(const StudentsUnavailable());

  AppFailure _failure(Object error) => switch (error) {
    FirebaseException(code: 'permission-denied') => const StudentsAccessDenied(),
    _ => const UnknownFailure(),
  };
}
