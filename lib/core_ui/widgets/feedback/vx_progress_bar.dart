import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxProgressBar extends StatelessWidget {
  const VxProgressBar({required this.value, this.tone = VxTone.blue, this.onBlue = false, super.key});

  final double value;
  final VxTone tone;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: VxRadius.pill,
    child: LinearProgressIndicator(
      value: value.clamp(0, 1),
      minHeight: VxSpacing.progressHeight,
      color: onBlue ? VxColors.mint : tone.strong,
      backgroundColor: onBlue ? VxColors.blueSurface : VxColors.track,
    ),
  );
}
