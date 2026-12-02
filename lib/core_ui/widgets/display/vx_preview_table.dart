import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:voxo/core_ui/core_ui.dart';

class VxPreviewTable extends StatelessWidget {
  const VxPreviewTable({
    required this.headers,
    required this.rows,
    required this.emptyLabel,
    this.flexes = const <int>[],
    super.key,
  });

  final List<String> headers;
  final List<List<String>> rows;
  final String emptyLabel;
  final List<int> flexes;

  int _flexAt(int index) => index < flexes.length ? flexes[index] : 1;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: VxRadius.card,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: VxColors.surface,
        border: Border.all(color: VxColors.line),
        borderRadius: VxRadius.card,
      ),
      child: Column(
        children: <Widget>[
          ColoredBox(
            color: VxColors.blueSoft,
            child: VxPreviewRow(
              cells: headers,
              flexOf: _flexAt,
              style: VxTextStyles.tag.copyWith(color: VxColors.blue, fontSize: 13),
              emptyLabel: emptyLabel,
            ),
          ),
          for (final List<String> row in rows)
            VxPreviewRow(
              cells: row,
              flexOf: _flexAt,
              style: VxTextStyles.detail.copyWith(color: VxColors.ink),
              firstStyle: Some(VxTextStyles.detail.copyWith(color: VxColors.ink, fontWeight: FontWeight.w600)),
              emptyLabel: emptyLabel,
            ),
        ],
      ),
    ),
  );
}
