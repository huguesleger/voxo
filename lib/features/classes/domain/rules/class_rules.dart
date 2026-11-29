import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/school_class_draft.dart';

const int maximumClassNameLength = 40;
const int maximumSubjectLength = 60;

String classLevel(String name) {
  final String first = name.trim().split(RegExp(r'\s+')).first;
  return first.length <= 3 ? first : first.substring(0, 3);
}

Option<SchoolClassDraft> classDraft(String name, String subject) => Option<String>.of(name.trim())
    .filter((String name) => name.isNotEmpty && name.length <= maximumClassNameLength)
    .flatMap(
      (String name) => Option<String>.of(subject.trim())
          .filter((String subject) => subject.length <= maximumSubjectLength)
          .map(
            (String subject) => SchoolClassDraft(
              name: name,
              subject: Option<String>.of(subject).filter((String subject) => subject.isNotEmpty),
            ),
          ),
    );

List<SchoolClass> sortedClasses(List<SchoolClass> classes) =>
    <SchoolClass>[...classes]
      ..sort((SchoolClass a, SchoolClass b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
