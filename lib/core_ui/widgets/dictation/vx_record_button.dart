import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxRecordButton extends StatelessWidget {
  const VxRecordButton({
    required this.icon,
    required this.label,
    required this.pressed,
    required this.onHoldStart,
    required this.onHoldEnd,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool pressed;
  final VoidCallback onHoldStart;
  final VoidCallback onHoldEnd;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Listener(
          onPointerDown: (_) => onHoldStart(),
          onPointerUp: (_) => onHoldEnd(),
          onPointerCancel: (_) => onHoldEnd(),
          child: AnimatedScale(
            scale: pressed ? 1.12 : 1,
            duration: const Duration(milliseconds: 150),
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(color: pressed ? VxColors.mintDeep : VxColors.blueSurface, spreadRadius: 8),
                ],
              ),
              child: SizedBox.square(
                dimension: VxSpacing.recordButton,
                child: DecoratedBox(
                  decoration: const BoxDecoration(color: VxColors.mint, shape: BoxShape.circle),
                  child: Icon(icon, size: 30, color: VxColors.blue),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: VxSpacing.medium),
        Text(
          label,
          textAlign: TextAlign.center,
          style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted),
        ),
      ],
    ),
  );
}
