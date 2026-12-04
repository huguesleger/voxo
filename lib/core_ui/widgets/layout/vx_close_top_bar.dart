import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:voxo/core_ui/core_ui.dart';

class VxCloseTopBar extends StatelessWidget {
  const VxCloseTopBar({required this.title, required this.closeLabel, required this.onClose, super.key});

  final String title;
  final String closeLabel;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: VxSpacing.tapTarget + 6,
    child: Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Align(
          alignment: Alignment.centerLeft,
          child: VxRoundIconButton(
            icon: VxIcons.close,
            style: VxRoundIconStyle.onBlue,
            size: VxSpacing.tapTarget + 6,
            tooltip: Some(closeLabel),
            onPressed: onClose,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: VxSpacing.tapTarget + VxSpacing.medium),
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: VxTextStyles.detail.copyWith(color: VxColors.onBlueMuted, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}
