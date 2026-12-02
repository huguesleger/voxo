import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxStepTitle extends StatelessWidget {
  const VxStepTitle({required this.number, required this.title, this.trailing = const None(), super.key});

  final int number;
  final String title;
  final Option<String> trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: VxSpacing.fieldGap),
    child: Row(
      children: <Widget>[
        Container(
          width: VxSpacing.statusIcon,
          height: VxSpacing.statusIcon,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: VxColors.blue, shape: BoxShape.circle),
          child: Text('$number', style: VxTextStyles.tag.copyWith(color: VxColors.onBlue)),
        ),
        const SizedBox(width: VxSpacing.fieldGap),
        Expanded(
          child: Semantics(header: true, child: Text(title, style: VxTextStyles.itemTitle)),
        ),
        ...trailing.match(
          () => const <Widget>[],
          (String trailing) => <Widget>[
            Text(trailing, style: VxTextStyles.detail.copyWith(fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    ),
  );
}
