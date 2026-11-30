enum ExportFormat {
  xlsx('xlsx'),
  ods('ods')
  ;

  const ExportFormat(this.extension);

  final String extension;
}
