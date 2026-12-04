import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/core/firebase/firestore_write.dart';
import 'package:voxo/features/classes/data/mappers/school_class_mapper.dart';
import 'package:voxo/features/classes/domain/classes_failure.dart';

const int _batchSize = 400;

typedef SchoolClassSnapshot = ({String id, SchoolClassData data});

final class FirestoreClassesDataSource {
  FirestoreClassesDataSource(this._connection);

  final FirebaseConnection _connection;

  Stream<Either<AppFailure, List<SchoolClassSnapshot>>> watchClasses(String teacherId, String yearId) =>
      _connection.isConfigured
      ? Stream<FirebaseFirestore>.fromFuture(_connection.firestore)
            .asyncExpand((FirebaseFirestore firestore) => _classes(firestore, teacherId, yearId).snapshots())
            .map(
              (QuerySnapshot<SchoolClassData> snapshot) =>
                  Either<AppFailure, List<SchoolClassSnapshot>>.right(<SchoolClassSnapshot>[
                    for (final QueryDocumentSnapshot<SchoolClassData> document in snapshot.docs)
                      (id: document.id, data: document.data()),
                  ]),
            )
            .transform(
              StreamTransformer<
                Either<AppFailure, List<SchoolClassSnapshot>>,
                Either<AppFailure, List<SchoolClassSnapshot>>
              >.fromHandlers(
                handleError:
                    (Object error, StackTrace stack, EventSink<Either<AppFailure, List<SchoolClassSnapshot>>> sink) {
                      log('watch', name: 'voxo.classes', stackTrace: stack);
                      sink.add(Either<AppFailure, List<SchoolClassSnapshot>>.left(_failure(error)));
                    },
              ),
            )
      : Stream<Either<AppFailure, List<SchoolClassSnapshot>>>.value(
          Either<AppFailure, List<SchoolClassSnapshot>>.left(const ClassesUnavailable()),
        );

  Stream<Either<AppFailure, Option<SchoolClassSnapshot>>> watchClass(String teacherId, String yearId, String classId) =>
      _connection.isConfigured
      ? Stream<FirebaseFirestore>.fromFuture(_connection.firestore)
            .asyncExpand(
              (FirebaseFirestore firestore) => _classes(firestore, teacherId, yearId).doc(classId).snapshots(),
            )
            .map(
              (DocumentSnapshot<SchoolClassData> document) => Either<AppFailure, Option<SchoolClassSnapshot>>.right(
                Option<SchoolClassData>.fromNullable(
                  document.data(),
                ).map((SchoolClassData data) => (id: document.id, data: data)),
              ),
            )
            .transform(
              StreamTransformer<
                Either<AppFailure, Option<SchoolClassSnapshot>>,
                Either<AppFailure, Option<SchoolClassSnapshot>>
              >.fromHandlers(
                handleError:
                    (Object error, StackTrace stack, EventSink<Either<AppFailure, Option<SchoolClassSnapshot>>> sink) {
                      log('watchClass', name: 'voxo.classes', stackTrace: stack);
                      sink.add(Either<AppFailure, Option<SchoolClassSnapshot>>.left(_failure(error)));
                    },
              ),
            )
      : Stream<Either<AppFailure, Option<SchoolClassSnapshot>>>.value(
          Either<AppFailure, Option<SchoolClassSnapshot>>.left(const ClassesUnavailable()),
        );

  TaskEither<AppFailure, Unit> createClass(String teacherId, String yearId, SchoolClassData data) =>
      _perform((FirebaseFirestore firestore) async {
        await _classes(
          firestore,
          teacherId,
          yearId,
        ).add(<String, Object?>{...data, 'createdAt': FieldValue.serverTimestamp()});
        return unit;
      });

  TaskEither<AppFailure, Unit> updateClass(String teacherId, String yearId, String classId, SchoolClassData data) =>
      _perform((FirebaseFirestore firestore) async {
        await _classes(firestore, teacherId, yearId).doc(classId).update(data);
        return unit;
      });

  TaskEither<AppFailure, Unit> deleteClass(String teacherId, String yearId, String classId) =>
      _perform((FirebaseFirestore firestore) async {
        final DocumentReference<SchoolClassData> schoolClass = _classes(firestore, teacherId, yearId).doc(classId);
        final List<DocumentReference<Object?>> references = <DocumentReference<Object?>>[
          ...await _children(schoolClass, 'appreciations'),
          ...await _children(schoolClass, 'students'),
          schoolClass,
        ];
        final List<Future<void>> commits = <Future<void>>[
          for (int start = 0; start < references.length; start += _batchSize)
            references
                .skip(start)
                .take(_batchSize)
                .fold(
                  firestore.batch(),
                  (WriteBatch batch, DocumentReference<Object?> reference) => batch..delete(reference),
                )
                .commit(),
        ];
        await confirmedOrQueued(Future.wait(commits));
        return unit;
      });

  Future<List<DocumentReference<Object?>>> _children(DocumentReference<Object?> parent, String collection) async =>
      (await parent.collection(collection).get()).docs
          .map((QueryDocumentSnapshot<Map<String, dynamic>> document) => document.reference)
          .toList();

  CollectionReference<SchoolClassData> _classes(FirebaseFirestore firestore, String teacherId, String yearId) =>
      firestore.collection('teachers').doc(teacherId).collection('schoolYears').doc(yearId).collection('classes');

  TaskEither<AppFailure, T> _perform<T>(Future<T> Function(FirebaseFirestore) action) => _connection.isConfigured
      ? TaskEither<AppFailure, T>.tryCatch(() async => action(await _connection.firestore), (
          Object error,
          StackTrace stack,
        ) {
          log('write', name: 'voxo.classes', stackTrace: stack);
          return _failure(error);
        })
      : TaskEither<AppFailure, T>.left(const ClassesUnavailable());

  AppFailure _failure(Object error) => switch (error) {
    FirebaseException(code: 'permission-denied') => const ClassesAccessDenied(),
    _ => const UnknownFailure(),
  };
}
