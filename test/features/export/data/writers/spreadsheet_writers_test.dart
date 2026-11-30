import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/features/export/data/writers/ods_writer.dart';
import 'package:voxo/features/export/data/writers/xlsx_writer.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';
import 'package:xml/xml.dart';

import '../../export_fixtures.dart';

void main() {
  const List<ExportSheet> sheets = <ExportSheet>[
    ExportSheet(
      name: '4e B',
      rows: <ExportRow>[(lastName: 'Benali', firstName: 'Inès', appreciation: 'Bon travail & <efforts>.\nContinue.')],
    ),
    ExportSheet(name: '3e A', rows: <ExportRow>[]),
  ];

  String read(Archive archive, String name) => utf8.decode(archive.findFile(name)!.content as List<int>);

  test('writes a valid xlsx workbook with one sheet per class', () {
    final Uint8List bytes = writeXlsx(headers, sheets);
    final Archive archive = ZipDecoder().decodeBytes(bytes);
    final XmlDocument workbook = XmlDocument.parse(read(archive, 'xl/workbook.xml'));
    expect(workbook.findAllElements('sheet').map((XmlElement e) => e.getAttribute('name')), <String>['4e B', '3e A']);
    final XmlDocument sheet = XmlDocument.parse(read(archive, 'xl/worksheets/sheet1.xml'));
    expect(sheet.findAllElements('t').map((XmlElement e) => e.innerText), <String>[
      'Nom',
      'Prénom',
      'Appréciation',
      'Benali',
      'Inès',
      'Bon travail & <efforts>.\nContinue.',
    ]);
    for (final ArchiveFile file in archive.files.where((ArchiveFile f) => f.name.endsWith('.xml'))) {
      expect(() => XmlDocument.parse(read(archive, file.name)), returnsNormally, reason: file.name);
    }
  });

  test('writes a valid ods document whose mimetype comes first, uncompressed', () {
    final Uint8List bytes = writeOds(headers, sheets);
    expect(latin1.decode(bytes.sublist(30, 38)), 'mimetype');
    final Archive archive = ZipDecoder().decodeBytes(bytes);
    expect(read(archive, 'mimetype'), 'application/vnd.oasis.opendocument.spreadsheet');
    final XmlDocument content = XmlDocument.parse(read(archive, 'content.xml'));
    expect(
      content.findAllElements('table:table').map((XmlElement e) => e.getAttribute('table:name')),
      <String>['4e B', '3e A'],
    );
    expect(content.findAllElements('text:p').map((XmlElement e) => e.innerText), <String>[
      'Nom',
      'Prénom',
      'Appréciation',
      'Benali',
      'Inès',
      'Bon travail & <efforts>.',
      'Continue.',
      'Nom',
      'Prénom',
      'Appréciation',
    ]);
    expect(() => XmlDocument.parse(read(archive, 'META-INF/manifest.xml')), returnsNormally);
  });
}
