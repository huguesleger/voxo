import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_candidate.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';
import 'package:voxo/features/roster_import/domain/roster_failure.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

const List<String> _nameHeaders = <String>['eleves', 'eleve', 'nom', 'nom prenom', 'identite'];

typedef RosterColumns = ({int name, Option<int> accommodations});

RosterTable normalizedTable(List<List<String>> rows) {
  final List<List<String>> filled = <List<String>>[
    for (final List<String> row in rows)
      if (row.any((String cell) => cell.trim().isNotEmpty))
        <String>[for (final String cell in row) cell.replaceAll('﻿', '').trim()],
  ];
  final int width = filled.fold(0, (int width, List<String> row) => row.length > width ? row.length : width);
  return RosterTable(<List<String>>[
    for (final List<String> row in filled) <String>[...row, ...List<String>.filled(width - row.length, '')],
  ]);
}

Option<RosterColumns> rosterColumns(RosterTable table) =>
    Option<List<String>>.fromNullable(table.rows.firstOrNull).flatMap(
      (List<String> header) =>
          Option<int>.fromPredicate(
            header.indexWhere((String cell) => _nameHeaders.contains(foldName(cell))),
            (int index) => index >= 0,
          ).map(
            (int name) => (
              name: name,
              accommodations: Option<int>.fromPredicate(
                <int>[
                          for (int column = 0; column < header.length; column++)
                            if (column != name && header[column].isEmpty) column,
                        ]
                        .where((int column) => table.rows.skip(1).any((List<String> row) => row[column].isNotEmpty))
                        .firstOrNull ??
                    -1,
                (int index) => index >= 0,
              ),
            ),
          ),
    );

bool _isUpperWord(String word) => word.toUpperCase() == word && word.toLowerCase() != word;

(String, String) splitPronoteName(String fullName) {
  final List<String> words = fullName.trim().split(RegExp(r'\s+')).where((String word) => word.isNotEmpty).toList();
  final int firstLower = words.indexWhere((String word) => !_isUpperWord(word));
  return switch (firstLower) {
    -1 => (words.join(' '), ''),
    0 => (words.length > 1 ? words.last : words.join(), words.length > 1 ? words.take(words.length - 1).join(' ') : ''),
    _ => (words.take(firstLower).join(' '), words.skip(firstLower).join(' ')),
  };
}

Option<StudentDraft> _rowDraft(List<String> row, RosterColumns columns) {
  final (String lastName, String firstName) = splitPronoteName(row[columns.name]);
  return studentDraft(
    lastName,
    firstName,
    accommodations: columns.accommodations.match(
      () => const <String>[],
      (int column) => parseAccommodations(row[column]),
    ),
  );
}

Either<AppFailure, List<StudentDraft>> pronoteDrafts(RosterTable table) => rosterColumns(table)
    .toEither<AppFailure>(() => const RosterNameColumnMissing())
    .map(
      (RosterColumns columns) => <StudentDraft>[
        for (final List<String> row in table.rows.skip(1))
          ..._rowDraft(row, columns).match(() => const <StudentDraft>[], (StudentDraft draft) => <StudentDraft>[draft]),
      ],
    )
    .flatMap(
      (List<StudentDraft> drafts) =>
          drafts.isEmpty ? Either<AppFailure, List<StudentDraft>>.left(const RosterEmpty()) : right(drafts),
    );

String _key(String lastName, String firstName) => '${foldName(lastName)}|${foldName(firstName)}';

List<RosterCandidate> rosterCandidates(List<StudentDraft> drafts, List<Student> existing) {
  final Set<String> known = <String>{for (final Student student in existing) _key(student.lastName, student.firstName)};
  return <RosterCandidate>[
    for (final StudentDraft draft in drafts)
      RosterCandidate(draft: draft, duplicate: !known.add(_key(draft.lastName, draft.firstName))),
  ];
}

List<StudentDraft> newDrafts(List<RosterCandidate> candidates) => <StudentDraft>[
  for (final RosterCandidate candidate in candidates)
    if (!candidate.duplicate) candidate.draft,
];
