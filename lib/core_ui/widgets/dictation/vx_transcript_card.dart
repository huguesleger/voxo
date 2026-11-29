import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxTranscriptCard extends StatelessWidget {
  const VxTranscriptCard({
    required this.label,
    required this.counter,
    required this.confirmedText,
    required this.pendingText,
    super.key,
  });

  final String label;
  final String counter;
  final String confirmedText;
  final String pendingText;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: VxColors.blueDeep, borderRadius: VxRadius.card),
    child: Padding(
      padding: const EdgeInsets.all(VxSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(label.toUpperCase(), style: VxTextStyles.overline.copyWith(color: VxColors.mint)),
              ),
              Text(counter, style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted)),
            ],
          ),
          const SizedBox(height: VxSpacing.fieldGap),
          Semantics(
            liveRegion: true,
            child: Text.rich(
              TextSpan(
                children: <InlineSpan>[
                  TextSpan(text: confirmedText),
                  TextSpan(
                    text: pendingText,
                    style: const TextStyle(color: VxColors.onBlueFaint),
                  ),
                  const TextSpan(
                    text: '|',
                    style: TextStyle(color: VxColors.mint),
                  ),
                ],
              ),
              style: VxTextStyles.transcript,
            ),
          ),
        ],
      ),
    ),
  );
}
