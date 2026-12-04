import 'dart:typed_data';

final class ExportFile {
  const ExportFile({required this.fileName, required this.mimeType, required this.bytes});

  final String fileName;
  final String mimeType;
  final Uint8List bytes;
}
