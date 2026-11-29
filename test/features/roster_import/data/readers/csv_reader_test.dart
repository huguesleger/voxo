import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/features/roster_import/data/readers/csv_reader.dart';

import '../../pronote_fixture.dart';

void main() {
  test('reads a Pronote CSV export in UTF-8 with BOM', () {
    final List<List<String>> rows = readCsv(Uint8List.fromList(utf8.encode(pronoteCsv)));
    expect(rows.first.first.replaceAll('﻿', ''), 'Élèves');
    expect(rows.first[7], '');
    expect(rows[2][0], 'DE LA TOUR MARTIN Élise');
    expect(rows[5][7], 'PAP (Dysgraphie, Dysorthographie) (PAP EN COURS)');
  });

  test('reads a CSV saved in Windows encoding', () {
    final List<List<String>> rows = readCsv(Uint8List.fromList(latin1.encode('Élèves;;\r\n"ROUX Zoé";;"PAP"\r\n')));
    expect(rows[1], <String>['ROUX Zoé', '', 'PAP']);
  });
}
