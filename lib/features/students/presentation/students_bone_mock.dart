import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

final List<Student> studentsBoneMock = <Student>[
  for (int index = 0; index < 6; index++)
    Student(id: StudentId('bone-$index'), lastName: t.students.boneName, firstName: '', archived: false),
];
