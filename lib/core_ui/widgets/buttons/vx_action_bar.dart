import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxActionBar extends StatelessWidget {
  const VxActionBar({
    required this.title,
    required this.icon,
    required this.onPressed,
    this.subtitle = const None(),
    this.enabled = true,
    super.key,
  });

  final String title;
  final Option<String> subtitle;
  final IconData icon;
  final VoidCallback onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) => Material(
    color: enabled ? VxColors.blue : VxColors.disabled,
    shape: const RoundedRectangleBorder(borderRadius: VxRadius.button),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: enabled ? onPressed : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(VxSpacing.medium, VxSpacing.small, VxSpacing.small, VxSpacing.small),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: VxTextStyles.button.copyWith(color: enabled ? VxColors.onBlue : VxColors.secondaryText),
                  ),
                  ...subtitle.match(
                    () => const <Widget>[],
                    (String subtitle) => <Widget>[
                      Text(
                        subtitle,
                        style: VxTextStyles.caption.copyWith(
                          color: enabled ? VxColors.onBlueMuted : VxColors.placeholder,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ExcludeSemantics(
              child: Container(
                width: VxSpacing.tapTarget - 8,
                height: VxSpacing.tapTarget - 8,
                decoration: BoxDecoration(color: enabled ? VxColors.mint : VxColors.blueSoft, shape: BoxShape.circle),
                child: Icon(icon, size: 20, color: enabled ? VxColors.blue : VxColors.placeholder),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
