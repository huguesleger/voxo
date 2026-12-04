import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxNumberedStep extends StatelessWidget {
  const VxNumberedStep({required this.number, required this.lead, required this.emphasis, super.key});

  final int number;
  final String lead;
  final String emphasis;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      Container(
        width: VxSpacing.statusIcon,
        height: VxSpacing.statusIcon,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: VxColors.onBlueFaint.withValues(alpha: 0.45), shape: BoxShape.circle),
        child: Text('$number', style: VxTextStyles.tag.copyWith(color: VxColors.onBlue)),
      ),
      const SizedBox(width: VxSpacing.fieldGap),
      Expanded(
        child: Text.rich(
          TextSpan(
            children: <InlineSpan>[
              TextSpan(text: lead),
              TextSpan(
                text: emphasis,
                style: const TextStyle(color: VxColors.onBlue, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
        ),
      ),
    ],
  );
}
