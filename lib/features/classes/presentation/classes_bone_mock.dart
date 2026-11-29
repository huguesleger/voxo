import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';

final List<SchoolClass> classesBoneMock = <SchoolClass>[
  for (int index = 0; index < 4; index++)
    SchoolClass(id: ClassId('bone-$index'), name: t.classes.boneName, subject: Some(t.classes.subjectHint)),
];
