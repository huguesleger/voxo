import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:voxo/features/export/data/writers/xml_text.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';

const String _xmlHead = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';
const String _main = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main';
const String _relationships = 'http://schemas.openxmlformats.org/officeDocument/2006/relationships';
const String _package = 'http://schemas.openxmlformats.org/package/2006/relationships';

Uint8List writeXlsx(ExportHeaders headers, List<ExportSheet> sheets) {
  final Archive archive = Archive()
    ..addFile(_file('[Content_Types].xml', _contentTypes(sheets.length)))
    ..addFile(_file('_rels/.rels', _rootRelationships))
    ..addFile(_file('xl/workbook.xml', _workbook(sheets)))
    ..addFile(_file('xl/_rels/workbook.xml.rels', _workbookRelationships(sheets.length)))
    ..addFile(_file('xl/styles.xml', _styles));
  for (final (int index, ExportSheet sheet) in sheets.indexed) {
    archive.addFile(_file('xl/worksheets/sheet${index + 1}.xml', _worksheet(headers, sheet)));
  }
  return ZipEncoder().encodeBytes(archive);
}

ArchiveFile _file(String name, String content) => ArchiveFile.bytes(name, utf8.encode(content));

String _contentTypes(int count) =>
    '$_xmlHead<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
    '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
    '<Default Extension="xml" ContentType="application/xml"/>'
    '<Override PartName="/xl/workbook.xml" '
    'ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
    '<Override PartName="/xl/styles.xml" '
    'ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
    '${List<String>.generate(count, (int index) => '<Override PartName="/xl/worksheets/sheet${index + 1}.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>').join()}'
    '</Types>';

const String _rootRelationships =
    '$_xmlHead<Relationships xmlns="$_package">'
    '<Relationship Id="rId1" Type="$_relationships/officeDocument" Target="xl/workbook.xml"/>'
    '</Relationships>';

String _workbook(List<ExportSheet> sheets) =>
    '$_xmlHead<workbook xmlns="$_main" xmlns:r="$_relationships"><sheets>'
    '${<String>[for (final (int index, ExportSheet sheet) in sheets.indexed) '<sheet name="${xmlText(sheet.name)}" sheetId="${index + 1}" r:id="rId${index + 1}"/>'].join()}'
    '</sheets></workbook>';

String _workbookRelationships(int count) =>
    '$_xmlHead<Relationships xmlns="$_package">'
    '${List<String>.generate(count, (int index) => '<Relationship Id="rId${index + 1}" Type="$_relationships/worksheet" Target="worksheets/sheet${index + 1}.xml"/>').join()}'
    '<Relationship Id="rId${count + 1}" Type="$_relationships/styles" Target="styles.xml"/>'
    '</Relationships>';

const String _styles =
    '$_xmlHead<styleSheet xmlns="$_main">'
    '<fonts count="2"><font><sz val="11"/><name val="Calibri"/></font>'
    '<font><b/><sz val="11"/><name val="Calibri"/></font></fonts>'
    '<fills count="2"><fill><patternFill patternType="none"/></fill>'
    '<fill><patternFill patternType="gray125"/></fill></fills>'
    '<borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>'
    '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
    '<cellXfs count="3">'
    '<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>'
    '<xf numFmtId="0" fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1"/>'
    '<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0" applyAlignment="1">'
    '<alignment wrapText="1" vertical="top"/></xf>'
    '</cellXfs></styleSheet>';

String _cell(String column, int row, String value, int style) =>
    '<c r="$column$row" t="inlineStr" s="$style"><is><t xml:space="preserve">${xmlText(value)}</t></is></c>';

String _worksheet(ExportHeaders headers, ExportSheet sheet) =>
    '$_xmlHead<worksheet xmlns="$_main">'
    '<cols><col min="1" max="1" width="22" customWidth="1"/><col min="2" max="2" width="18" customWidth="1"/>'
    '<col min="3" max="3" width="90" customWidth="1"/></cols><sheetData>'
    '<row r="1">${_cell('A', 1, headers.lastName, 1)}${_cell('B', 1, headers.firstName, 1)}'
    '${_cell('C', 1, headers.appreciation, 1)}</row>'
    '${<String>[for (final (int index, ExportRow row) in sheet.rows.indexed) '<row r="${index + 2}">${_cell('A', index + 2, row.lastName, 2)}${_cell('B', index + 2, row.firstName, 2)}${_cell('C', index + 2, row.appreciation, 2)}</row>'].join()}'
    '</sheetData></worksheet>';
