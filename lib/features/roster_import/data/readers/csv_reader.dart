import 'dart:convert';
import 'dart:typed_data';

import 'package:csv/csv.dart';

List<List<String>> readCsv(Uint8List bytes) {
  final String text = _decode(bytes).replaceFirst('﻿', '');
  return <List<String>>[
    for (final List<dynamic> row in Csv().decode(text)) <String>[for (final dynamic cell in row) '$cell'],
  ];
}

String _decode(Uint8List bytes) {
  final String text = utf8.decode(bytes, allowMalformed: true);
  return text.contains('\uFFFD') ? latin1.decode(bytes) : text;
}
