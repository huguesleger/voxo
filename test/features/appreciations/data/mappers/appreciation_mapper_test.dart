import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/data/mappers/appreciation_mapper.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

void main() {
  test('round trips an appreciation and builds its document id', () {
    const Appreciation appreciation = Appreciation(
      student: StudentId('lea'),
      period: Period.t2,
      text: 'Très bon trimestre.',
      status: AppreciationStatus.done,
    );
    expect(appreciationDocumentId(appreciation), 't2_lea');
    final Appreciation read = firestoreToAppreciation(
      appreciationToFirestore(appreciation),
    ).getOrElse(() => throw StateError('none'));
    expect(
      (read.student, read.period, read.text, read.status),
      (appreciation.student, Period.t2, 'Très bon trimestre.', AppreciationStatus.done),
    );
  });

  test('ignores a document without a known period', () {
    expect(firestoreToAppreciation(<String, Object?>{'studentId': 'lea', 'periodId': 'x'}).isNone(), isTrue);
  });
}
