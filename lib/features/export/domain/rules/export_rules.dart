import 'package:fpdart/fpdart.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

const int maximumSheetNameLength = 31;

List<ExportRow> exportRows(List<Student> students, Map<StudentId, Appreciation> appreciations) => <ExportRow>[
  for (final Student student in presentStudents(students))
    (
      lastName: student.lastName,
      firstName: student.firstName,
      appreciation: isWritten(appreciations, student.id)
          ? Option<Appreciation>.fromNullable(appreciations[student.id]).match(() => '', (Appreciation a) => a.text)
          : '',
    ),
];

int missingCount(List<Student> students, Map<StudentId, Appreciation> appreciations) {
  final List<Student> present = presentStudents(students);
  return present.length - writtenCount(present, appreciations);
}

String sheetName(String name, int index) {
  final String cleaned = name.replaceAll(RegExp(r'[\[\]:*?/\\]'), ' ').trim();
  final String safe = cleaned.isEmpty ? '${index + 1}' : cleaned;
  return safe.length > maximumSheetNameLength ? safe.substring(0, maximumSheetNameLength) : safe;
}

List<ExportSheet> uniqueSheetNames(List<ExportSheet> sheets) {
  final Set<String> used = <String>{};
  return <ExportSheet>[
    for (final (int index, ExportSheet sheet) in sheets.indexed)
      ExportSheet(
        name: () {
          final String base = sheetName(sheet.name, index);
          final String name = used.contains(base.toLowerCase())
              ? '${base.substring(0, base.length > 27 ? 27 : base.length)} (${index + 1})'
              : base;
          used.add(name.toLowerCase());
          return name;
        }(),
        rows: sheet.rows,
      ),
  ];
}

String exportFileName(String title, ExportFormat format) =>
    '${title.replaceAll(RegExp(r'[/\\:*?"<>|]'), '-').trim()}.${format.extension}';
