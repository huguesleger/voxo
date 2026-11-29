import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxPreviewTable extends StatelessWidget {
  const VxPreviewTable({required this.headers, required this.rows, this.flexes = const <int>[], super.key});

  final List<String> headers;
  final List<List<String>> rows;
  final List<int> flexes;

  int _flexAt(int index) => index < flexes.length ? flexes[index] : 1;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: VxRadius.tile,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: VxColors.surface,
        border: Border.all(color: VxColors.line),
        borderRadius: VxRadius.tile,
      ),
      child: Column(
        children: <Widget>[
          ColoredBox(
            color: VxColors.blue,
            child: VxPreviewRow(
              cells: headers,
              flexOf: _flexAt,
              style: VxTextStyles.tag.copyWith(color: VxColors.onBlue),
            ),
          ),
          for (final List<String> row in rows)
            VxPreviewRow(
              cells: row,
              flexOf: _flexAt,
              style: VxTextStyles.caption.copyWith(color: VxColors.ink),
            ),
        ],
      ),
    ),
  );
}
