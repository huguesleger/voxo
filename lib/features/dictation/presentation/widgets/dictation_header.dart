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
            size: VxSpacing.tapTarget + 6,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
      const SizedBox(height: VxSpacing.large),
      Row(
        children: <Widget>[
          VxAvatar(initials: request.initials, size: VxSpacing.avatarLarge, onBlue: true),
          const SizedBox(width: VxSpacing.fieldGap),
          Expanded(
            child: Text(request.studentName, style: VxTextStyles.title.copyWith(color: VxColors.onBlue)),
          ),
        ],
      ),
    ],
  );
}
