typedef ExportRow = ({String lastName, String firstName, String appreciation});

final class ExportSheet {
  const ExportSheet({required this.name, required this.rows});

  final String name;
  final List<ExportRow> rows;
}
