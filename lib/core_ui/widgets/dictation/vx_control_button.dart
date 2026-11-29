import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxControlButton extends StatelessWidget {
  const VxControlButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.emphasized = false,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool emphasized;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Material(
          color: emphasized ? VxColors.surface : VxColors.blueSurface,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: SizedBox.square(
              dimension: VxSpacing.controlButton,
              child: Icon(icon, size: 20, color: emphasized ? VxColors.blue : VxColors.onBlue),
            ),
          ),
        ),
        const SizedBox(height: VxSpacing.small),
        Text(
          label,
          textAlign: TextAlign.center,
          style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted),
        ),
      ],
    ),
  );
}
