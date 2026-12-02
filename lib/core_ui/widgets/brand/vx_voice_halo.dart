import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxVoiceHalo extends StatelessWidget {
  const VxVoiceHalo({this.size = 190, super.key});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.12),
      decoration: const BoxDecoration(color: VxColors.blueSurface, shape: BoxShape.circle),
      child: Container(
        padding: EdgeInsets.all(size * 0.1),
        decoration: const BoxDecoration(color: VxColors.blueDeep, shape: BoxShape.circle),
        child: Container(
          decoration: BoxDecoration(
            color: VxColors.blue,
            shape: BoxShape.circle,
            border: Border.all(color: VxColors.mint, width: 1.5),
          ),
          child: Center(
            child: MediaQuery.disableAnimationsOf(context)
                ? Assets.waveform.voxoWaveform.svg(height: size * 0.26)
                : Assets.waveform.voxoWaveformAnimation.lottie(height: size * 0.26),
          ),
        ),
      ),
    ),
  );
}
