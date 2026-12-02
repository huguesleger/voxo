import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/classes/domain/entities/year_overview.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';
import 'package:voxo/features/export/domain/rules/export_rules.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

import '../../../classes/classes_fixtures.dart';
import '../../../students/students_fixtures.dart';
import '../../export_fixtures.dart';

void main() {
  final Student ines = student('Inès', 'Benali');
  final Student lea = student('Léa', 'Martin');
  final Student zoe = student('Zoé', 'Roux', archived: true);
  final Map<StudentId, Appreciation> appreciations = <StudentId, Appreciation>{
    ines.id: appreciationOf(ines, AppreciationStatus.done, 'Excellent trimestre.'),
    lea.id: appreciationOf(lea, AppreciationStatus.draft, 'Brouillon en cours.'),
  };

  test('exports the present students with their written appreciation only', () {
    expect(exportRows(<Student>[ines, lea, zoe], appreciations), <ExportRow>[
      (lastName: 'Benali', firstName: 'Inès', appreciation: 'Excellent trimestre.'),
      (lastName: 'Martin', firstName: 'Léa', appreciation: ''),
    ]);
  });

  test('counts the appreciations still to write', () {
    expect(missingCount(<Student>[ines, lea, zoe], appreciations), 1);
  });

  test('cleans the sheet names and keeps them unique', () {
    expect(sheetName('4e B / Latin', 0), '4e B   Latin');
    expect(sheetName('???', 2), '3');
    expect(sheetName('x' * 40, 0).length, 31);
    expect(
      uniqueSheetNames(<ExportSheet>[
        const ExportSheet(name: '4e B', rows: <ExportRow>[]),
        const ExportSheet(name: '4E B', rows: <ExportRow>[]),
      ]).map((ExportSheet sheet) => sheet.name),
      <String>['4e B', '4E B (2)'],
    );
  });

  test('builds a file name without forbidden characters', () {
    expect(exportFileName('Voxo - 4e B - T1/T2', ExportFormat.ods), 'Voxo - 4e B - T1-T2.ods');
  });

  test('puts the classes with students first and never picks an empty class by default', () {
    final SchoolClass fourthA = schoolClass('4e A');
    final SchoolClass fifthB = schoolClass('5e B');
    final Map<ClassId, ClassProgress> progress = <ClassId, ClassProgress>{
      fourthA.id: (students: const <Student>[], appreciations: const <StudentId, Appreciation>{}),
      fifthB.id: (students: <Student>[ines], appreciations: const <StudentId, Appreciation>{}),
    };
    final List<SchoolClass> classes = <SchoolClass>[fourthA, fifthB];
    expect(exportClassOrder(classes, progress), <SchoolClass>[fifthB, fourthA]);
    expect(defaultExportClass(classes, progress, const None()), fifthB.id);
    expect(defaultExportClass(classes, progress, Some(fourthA.id)), fifthB.id);
    expect(defaultExportClass(classes, progress, Some(fifthB.id)), fifthB.id);
  });
}
