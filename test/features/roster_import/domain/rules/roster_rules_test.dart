import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/roster_import/data/readers/csv_reader.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_candidate.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_table.dart';
import 'package:voxo/features/roster_import/domain/roster_failure.dart';
import 'package:voxo/features/roster_import/domain/rules/roster_rules.dart';
import 'package:voxo/features/students/domain/entities/student.dart';
import 'package:voxo/features/students/domain/entities/student_draft.dart';

import '../../../students/students_fixtures.dart';
import '../../pronote_fixture.dart';

RosterTable table(String csv) => normalizedTable(readCsv(Uint8List.fromList(utf8.encode(csv))));

List<StudentDraft> drafts(String csv) =>
    pronoteDrafts(table(csv)).getOrElse((AppFailure failure) => throw StateError('$failure'));

void main() {
  test('finds the students column and the unnamed accommodations column', () {
    expect(rosterColumns(table(pronoteCsv)), const Some((name: 0, accommodations: Some(7))));
  });

  test('keeps only the names and the accommodations of a Pronote export', () {
    expect(
      drafts(pronoteCsv).map((StudentDraft d) => '${d.lastName} / ${d.firstName} / ${d.accommodations.join(' | ')}'),
      <String>[
        'DURAND / Alice / ',
        'DE LA TOUR MARTIN / Élise / PAP',
        'PETIT / Jean-Marc / PPS avec AESH',
        'ROUX / Zoé / PAP (Troubles spécifiques du langage écrit)',
        'LEFORT / Noé / PAP (Dysgraphie, Dysorthographie) (PAP EN COURS)',
      ],
    );
  });

  test('splits the name on the words written in capitals', () {
    expect(splitPronoteName('BEMER NIELSEN Maël'), ('BEMER NIELSEN', 'Maël'));
    expect(splitPronoteName('Lucas BERNARD'), ('BERNARD', 'Lucas'));
    expect(splitPronoteName('DUPONT'), ('DUPONT', ''));
  });

  test('refuses a file without the students column', () {
    expect(
      pronoteDrafts(table('Nom de famille;Classe\r\nDUPONT;5e A')),
      left<AppFailure, List<StudentDraft>>(const RosterNameColumnMissing()),
    );
    expect(pronoteDrafts(table(pronoteHeader)), left<AppFailure, List<StudentDraft>>(const RosterEmpty()));
  });

  test('marks the students already in the class', () {
    final List<RosterCandidate> candidates = rosterCandidates(drafts(pronoteCsv), <Student>[
      student('Alice', 'Durand'),
    ]);
    expect(candidates.where((RosterCandidate c) => c.duplicate).length, 1);
    expect(newDrafts(candidates).length, 4);
  });
}
