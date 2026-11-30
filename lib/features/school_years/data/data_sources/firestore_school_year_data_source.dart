import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/core/firebase/firestore_write.dart';
import 'package:voxo/features/school_years/data/mappers/school_year_mapper.dart';
import 'package:voxo/features/school_years/domain/school_year_failure.dart';

typedef SchoolYearSnapshot = ({String id, SchoolYearData data});

final class FirestoreSchoolYearDataSource {
  FirestoreSchoolYearDataSource(this._connection);

  final FirebaseConnection _connection;

  Stream<Either<AppFailure, List<SchoolYearSnapshot>>> watchYears(String teacherId) => _connection.isConfigured
      ? Stream<FirebaseFirestore>.fromFuture(_connection.firestore)
            .asyncExpand(
              (FirebaseFirestore firestore) => _years(firestore, teacherId).snapshots(),
            )
            .map(
              (QuerySnapshot<SchoolYearData> snapshot) =>
                  Either<AppFailure, List<SchoolYearSnapshot>>.right(<SchoolYearSnapshot>[
                    for (final QueryDocumentSnapshot<SchoolYearData> document in snapshot.docs)
                      (id: document.id, data: document.data()),
                  ]),
            )
            .transform(
              StreamTransformer<
                Either<AppFailure, List<SchoolYearSnapshot>>,
                Either<AppFailure, List<SchoolYearSnapshot>>
              >.fromHandlers(
                handleError:
                    (Object error, StackTrace stack, EventSink<Either<AppFailure, List<SchoolYearSnapshot>>> sink) {
                      log('watch', name: 'voxo.schoolYears', stackTrace: stack);
                      sink.add(Either<AppFailure, List<SchoolYearSnapshot>>.left(_failure(error)));
                    },
              ),
            )
      : Stream<Either<AppFailure, List<SchoolYearSnapshot>>>.value(
          Either<AppFailure, List<SchoolYearSnapshot>>.left(const SchoolYearUnavailable()),
        );

  TaskEither<AppFailure, Unit> createYear(String teacherId, String yearId, SchoolYearData data) =>
      _perform((FirebaseFirestore firestore) async {
        await confirmedOrQueued(
          _years(
            firestore,
            teacherId,
          ).doc(yearId).set(<String, Object?>{...data, 'createdAt': FieldValue.serverTimestamp()}),
        );
        return unit;
      });

  TaskEither<AppFailure, Unit> setActivePeriod(String teacherId, String yearId, String period) =>
      _perform((FirebaseFirestore firestore) async {
        await _years(firestore, teacherId).doc(yearId).update(<String, Object?>{'activePeriod': period});
        return unit;
      });

  CollectionReference<SchoolYearData> _years(FirebaseFirestore firestore, String teacherId) =>
      firestore.collection('teachers').doc(teacherId).collection('schoolYears');

  TaskEither<AppFailure, T> _perform<T>(Future<T> Function(FirebaseFirestore) action) => _connection.isConfigured
      ? TaskEither<AppFailure, T>.tryCatch(() async => action(await _connection.firestore), (
          Object error,
          StackTrace stack,
        ) {
          log('write', name: 'voxo.schoolYears', stackTrace: stack);
          return _failure(error);
        })
      : TaskEither<AppFailure, T>.left(const SchoolYearUnavailable());

  AppFailure _failure(Object error) => switch (error) {
    FirebaseException(code: 'permission-denied') => const SchoolYearAccessDenied(),
    _ => const UnknownFailure(),
  };
}
