import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

typedef AppreciationData = Map<String, Object?>;

String appreciationDocumentId(Appreciation appreciation) => '${appreciation.period.name}_${appreciation.student.value}';

Option<Appreciation> firestoreToAppreciation(AppreciationData data) =>
    Option<String>.fromNullable(
      data['studentId'] as String?,
    ).flatMap(
      (String student) => Option<Period>.fromNullable(Period.values.asNameMap()[data['periodId']]).map(
        (Period period) => Appreciation(
          student: StudentId(student),
          period: period,
          text: Option<String>.fromNullable(data['text'] as String?).getOrElse(() => ''),
          status: Option<AppreciationStatus>.fromNullable(
            AppreciationStatus.values.asNameMap()[data['status']],
          ).getOrElse(() => AppreciationStatus.draft),
          updatedAt: switch (data['updatedAt']) {
            final Timestamp timestamp => Some(timestamp.toDate()),
            _ => const None(),
          },
        ),
      ),
    );

AppreciationData appreciationToFirestore(Appreciation appreciation) => <String, Object?>{
  'studentId': appreciation.student.value,
  'periodId': appreciation.period.name,
  'text': appreciation.text,
  'status': appreciation.status.name,
};
