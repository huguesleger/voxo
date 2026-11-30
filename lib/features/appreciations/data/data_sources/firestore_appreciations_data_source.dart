import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/features/appreciations/data/mappers/appreciation_mapper.dart';
import 'package:voxo/features/appreciations/domain/appreciations_failure.dart';

typedef AppreciationsPath = ({String teacherId, String yearId, String classId});

final class FirestoreAppreciationsDataSource {
  FirestoreAppreciationsDataSource(this._connection);

  final FirebaseConnection _connection;

  Stream<Either<AppFailure, List<AppreciationData>>> watchAppreciations(AppreciationsPath path, String periodId) =>
      _connection.isConfigured
      ? Stream<FirebaseFirestore>.fromFuture(_connection.firestore)
            .asyncExpand(
              (FirebaseFirestore firestore) =>
                  _appreciations(firestore, path).where('periodId', isEqualTo: periodId).snapshots(),
            )
            .map(
              (QuerySnapshot<AppreciationData> snapshot) => Either<AppFailure, List<AppreciationData>>.right(
                <AppreciationData>[
                  for (final QueryDocumentSnapshot<AppreciationData> document in snapshot.docs) document.data(),
                ],
              ),
            )
            .transform(
              StreamTransformer<
                Either<AppFailure, List<AppreciationData>>,
                Either<AppFailure, List<AppreciationData>>
              >.fromHandlers(
                handleError:
                    (Object error, StackTrace stack, EventSink<Either<AppFailure, List<AppreciationData>>> sink) {
                      log('watch', name: 'voxo.appreciations', stackTrace: stack);
                      sink.add(Either<AppFailure, List<AppreciationData>>.left(_failure(error)));
                    },
              ),
            )
      : Stream<Either<AppFailure, List<AppreciationData>>>.value(
          Either<AppFailure, List<AppreciationData>>.left(const AppreciationsUnavailable()),
        );

  TaskEither<AppFailure, Unit> save(AppreciationsPath path, String documentId, AppreciationData data) =>
      _connection.isConfigured
      ? TaskEither<AppFailure, Unit>.tryCatch(
          () async {
            final FirebaseFirestore firestore = await _connection.firestore;
            await _appreciations(
              firestore,
              path,
            ).doc(documentId).set(<String, Object?>{...data, 'updatedAt': FieldValue.serverTimestamp()});
            return unit;
          },
          (Object error, StackTrace stack) {
            log('save', name: 'voxo.appreciations', stackTrace: stack);
            return _failure(error);
          },
        )
      : TaskEither<AppFailure, Unit>.left(const AppreciationsUnavailable());

  CollectionReference<AppreciationData> _appreciations(FirebaseFirestore firestore, AppreciationsPath path) => firestore
      .collection('teachers')
      .doc(path.teacherId)
      .collection('schoolYears')
      .doc(path.yearId)
      .collection('classes')
      .doc(path.classId)
      .collection('appreciations');

  AppFailure _failure(Object error) => switch (error) {
    FirebaseException(code: 'permission-denied') => const AppreciationsAccessDenied(),
    _ => const UnknownFailure(),
  };
}
