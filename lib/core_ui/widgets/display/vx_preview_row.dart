import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxPreviewRow extends StatelessWidget {
  const VxPreviewRow({
    required this.cells,
    required this.flexOf,
    required this.style,
    required this.emptyLabel,
    this.firstStyle = const None(),
    super.key,
  });

  final List<String> cells;
  final int Function(int) flexOf;
  final TextStyle style;
  final Option<TextStyle> firstStyle;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: VxColors.line)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: VxSpacing.fieldGap, vertical: VxSpacing.fieldGap),
      child: Row(
        children: <Widget>[
          for (final (int index, String cell) in cells.indexed)
            Expanded(
              flex: flexOf(index),
              child: Text(
                cell.trim().isEmpty ? emptyLabel : cell,
                style: cell.trim().isEmpty
                    ? style.copyWith(color: VxColors.placeholder, fontStyle: FontStyle.italic)
                    : index == 0
                    ? firstStyle.getOrElse(() => style)
                    : style,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    ),
  );
}
