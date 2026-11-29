import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxRecordButton extends StatelessWidget {
  const VxRecordButton({required this.icon, required this.label, required this.onPressed, super.key});

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        DecoratedBox(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[BoxShadow(color: VxColors.blueSurface, spreadRadius: 8)],
          ),
          child: Material(
            color: VxColors.mint,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: SizedBox.square(
                dimension: VxSpacing.recordButton,
                child: Icon(icon, size: 30, color: VxColors.blue),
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
