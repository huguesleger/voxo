import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';

typedef StudentData = Map<String, Object?>;

Student firestoreToStudent(String id, StudentData data) => Student(
  id: StudentId(id),
  lastName: Option<String>.fromNullable(data['lastName'] as String?).getOrElse(() => ''),
  firstName: Option<String>.fromNullable(data['firstName'] as String?).getOrElse(() => ''),
  archived: Option<bool>.fromNullable(data['archived'] as bool?).getOrElse(() => false),
  accommodations: Option<List<Object?>>.fromNullable(
    data['accommodations'] as List<Object?>?,
  ).match(() => const <String>[], (List<Object?> items) => items.whereType<String>().toList()),
);

StudentData studentDraftToFirestore(StudentDraft draft) => <String, Object?>{
  'lastName': draft.lastName,
  'firstName': draft.firstName,
  'accommodations': draft.accommodations,
};
