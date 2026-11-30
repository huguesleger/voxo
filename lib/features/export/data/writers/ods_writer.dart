import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:voxo/features/export/data/writers/xml_text.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/export/domain/entities/export_sheet.dart';

const String odsMimeType = 'application/vnd.oasis.opendocument.spreadsheet';
const String _xmlHead = '<?xml version="1.0" encoding="UTF-8"?>';

Uint8List writeOds(ExportHeaders headers, List<ExportSheet> sheets) {
  final Archive archive = Archive()
    ..addFile(ArchiveFile.bytes('mimetype', ascii.encode(odsMimeType))..compression = CompressionType.none)
    ..addFile(ArchiveFile.bytes('META-INF/manifest.xml', utf8.encode(_manifest)))
    ..addFile(ArchiveFile.bytes('content.xml', utf8.encode(_content(headers, sheets))));
  return ZipEncoder().encodeBytes(archive);
}

const String _manifest =
    '$_xmlHead<manifest:manifest xmlns:manifest="urn:oasis:names:tc:opendocument:xmlns:manifest:1.0" '
    'manifest:version="1.2">'
    '<manifest:file-entry manifest:full-path="/" manifest:version="1.2" manifest:media-type="$odsMimeType"/>'
    '<manifest:file-entry manifest:full-path="content.xml" manifest:media-type="text/xml"/>'
    '</manifest:manifest>';

String _cell(String value, String style) =>
    '<table:table-cell office:value-type="string" table:style-name="$style">'
    '${value.split('\n').map((String line) => '<text:p>${xmlText(line)}</text:p>').join()}'
    '</table:table-cell>';

String _row(List<String> values, String style) =>
    '<table:table-row>${values.map((String value) => _cell(value, style)).join()}</table:table-row>';

String _content(ExportHeaders headers, List<ExportSheet> sheets) =>
    '$_xmlHead<office:document-content '
    'xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0" '
    'xmlns:table="urn:oasis:names:tc:opendocument:xmlns:table:1.0" '
    'xmlns:text="urn:oasis:names:tc:opendocument:xmlns:text:1.0" '
    'xmlns:style="urn:oasis:names:tc:opendocument:xmlns:style:1.0" '
    'xmlns:fo="urn:oasis:names:tc:opendocument:xmlns:xsl-fo-compatible:1.0" office:version="1.2">'
    '<office:automatic-styles>'
    '<style:style style:name="co1" style:family="table-column"><style:table-column-properties style:column-width="4.5cm"/></style:style>'
    '<style:style style:name="co2" style:family="table-column"><style:table-column-properties style:column-width="3.5cm"/></style:style>'
    '<style:style style:name="co3" style:family="table-column"><style:table-column-properties style:column-width="16cm"/></style:style>'
    '<style:style style:name="ce1" style:family="table-cell"><style:text-properties fo:font-weight="bold"/></style:style>'
    '<style:style style:name="ce2" style:family="table-cell"><style:table-cell-properties fo:wrap-option="wrap" style:vertical-align="top"/></style:style>'
    '</office:automatic-styles><office:body><office:spreadsheet>'
    '${<String>[
      for (final ExportSheet sheet in sheets) '<table:table table:name="${xmlText(sheet.name)}">'
            '<table:table-column table:style-name="co1"/><table:table-column table:style-name="co2"/>'
            '<table:table-column table:style-name="co3"/>'
            '${_row(<String>[headers.lastName, headers.firstName, headers.appreciation], 'ce1')}'
            '${sheet.rows.map((ExportRow row) => _row(<String>[row.lastName, row.firstName, row.appreciation], 'ce2')).join()}'
            '</table:table>',
    ].join()}'
    '</office:spreadsheet></office:body></office:document-content>';
