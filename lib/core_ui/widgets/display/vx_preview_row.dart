import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxPreviewRow extends StatelessWidget {
  const VxPreviewRow({required this.cells, required this.flexOf, required this.style, super.key});

  final List<String> cells;
  final int Function(int) flexOf;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: VxColors.line)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: VxSpacing.small, vertical: VxSpacing.small),
      child: Row(
        children: <Widget>[
          for (final (int index, String cell) in cells.indexed)
            Expanded(
              flex: flexOf(index),
              child: Text(cell, style: style, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
        ],
      ),
    ),
  );
}
