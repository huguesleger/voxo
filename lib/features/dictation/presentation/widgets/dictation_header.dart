import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/dictation_request.dart';

class DictationHeader extends StatelessWidget {
  const DictationHeader({required this.request, super.key});

  final DictationRequest request;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Row(
        children: <Widget>[
          VxRoundIconButton(
            icon: VxIcons.back,
            style: VxRoundIconStyle.onBlue,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Text(
              request.position,
              textAlign: TextAlign.center,
              style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted),
            ),
          ),
          const SizedBox(width: VxSpacing.tapTarget),
        ],
      ),
      const SizedBox(height: VxSpacing.large),
      Row(
        children: <Widget>[
          VxAvatar(initials: request.initials, tone: VxTone.blue, size: VxSpacing.avatarLarge),
          const SizedBox(width: VxSpacing.fieldGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(request.studentName, style: VxTextStyles.title.copyWith(color: VxColors.onBlue)),
                Text(request.caption, style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted)),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}
