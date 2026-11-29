import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';

typedef SchoolClassData = Map<String, Object?>;

SchoolClass firestoreToSchoolClass(String id, SchoolClassData data) => SchoolClass(
  id: ClassId(id),
  name: Option<String>.fromNullable(data['name'] as String?).getOrElse(() => ''),
  subject: Option<String>.fromNullable(data['subject'] as String?),
);

SchoolClassData schoolClassDraftToFirestore(SchoolClassDraft draft) => <String, Object?>{
  'name': draft.name,
  'subject': draft.subject.toNullable(),
};
