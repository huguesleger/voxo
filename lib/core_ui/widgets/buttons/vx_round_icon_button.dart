import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxRoundIconButton extends StatelessWidget {
  const VxRoundIconButton({
    required this.icon,
    required this.onPressed,
    this.style = VxRoundIconStyle.outlined,
    this.tooltip = const None(),
    this.size = 36,
    this.enabled = true,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final VxRoundIconStyle style;
  final Option<String> tooltip;
  final double size;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color foreground, Color border) = switch (style) {
      VxRoundIconStyle.outlined => (VxColors.surface, VxColors.ink, VxColors.line),
      VxRoundIconStyle.filled => (VxColors.blue, VxColors.onBlue, VxColors.blue),
      VxRoundIconStyle.mint => (VxColors.mint, VxColors.blue, VxColors.mint),
      VxRoundIconStyle.soft => (VxColors.mintSoft, VxColors.mintDeep, VxColors.mintSoft),
      VxRoundIconStyle.onBlue => (VxColors.blueSurface, VxColors.onBlue, VxColors.blueSurface),
    };
    return SizedBox.square(
      dimension: VxSpacing.tapTarget,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: Center(
          child: Material(
            color: background,
            shape: CircleBorder(side: BorderSide(color: border)),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: enabled ? onPressed : null,
              child: Tooltip(
                message: tooltip.getOrElse(() => ''),
                child: SizedBox.square(
                  dimension: size,
                  child: Icon(icon, size: size * 0.5, color: foreground),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
