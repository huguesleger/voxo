import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/firebase/firebase_connection.dart';
import 'package:voxo/features/account/domain/account_failure.dart';

const int _batchSize = 400;
const GetOptions _fromServer = GetOptions(source: Source.server);

final class FirestoreTeacherDataSource {
  FirestoreTeacherDataSource(this._connection);

  final FirebaseConnection _connection;

  TaskEither<AppFailure, Unit> deleteAll(String teacherId) => _connection.isConfigured
      ? TaskEither<AppFailure, Unit>.tryCatch(
          () async {
            final FirebaseFirestore firestore = await _connection.firestore;
            final List<DocumentReference<Object?>> references = await _teacherDocuments(
              firestore.collection('teachers').doc(teacherId),
            );
            for (final List<DocumentReference<Object?>> chunk in _chunks(references)) {
              final WriteBatch batch = firestore.batch();
              for (final DocumentReference<Object?> reference in chunk) {
                batch.delete(reference);
              }
              await batch.commit();
            }
            return unit;
          },
          (Object error, StackTrace stack) {
            log('deleteAll', name: 'voxo.account', stackTrace: stack);
            return const AccountDataDeletionFailure();
          },
        )
      : TaskEither<AppFailure, Unit>.left(const AccountDataDeletionFailure());

  Future<List<DocumentReference<Object?>>> _teacherDocuments(DocumentReference<Object?> teacher) async {
    final List<DocumentReference<Object?>> years = await _children(teacher, 'schoolYears');
    final List<DocumentReference<Object?>> classes = <DocumentReference<Object?>>[
      for (final DocumentReference<Object?> year in years) ...await _children(year, 'classes'),
    ];
    return <DocumentReference<Object?>>[
      for (final DocumentReference<Object?> schoolClass in classes) ...<DocumentReference<Object?>>[
        ...await _children(schoolClass, 'appreciations'),
        ...await _children(schoolClass, 'students'),
      ],
      ...classes,
      ...years,
      teacher,
    ];
  }

  List<List<DocumentReference<Object?>>> _chunks(List<DocumentReference<Object?>> references) =>
      List<List<DocumentReference<Object?>>>.generate(
        (references.length / _batchSize).ceil(),
        (int index) => references.skip(index * _batchSize).take(_batchSize).toList(),
      );

  Future<List<DocumentReference<Object?>>> _children(DocumentReference<Object?> parent, String collection) async =>
      (await parent.collection(collection).get(_fromServer)).docs
          .map((QueryDocumentSnapshot<Map<String, dynamic>> document) => document.reference)
          .toList();
}
