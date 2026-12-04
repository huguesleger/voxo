import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxToastContent extends StatelessWidget {
  const VxToastContent({
    required this.title,
    required this.icon,
    this.tone = VxTone.mint,
    this.subtitle = const None(),
    this.action = const None(),
    this.onAction,
    super.key,
  });

  final String title;
  final IconData icon;
  final VxTone tone;
  final Option<String> subtitle;
  final Option<VxToastAction> action;
  final VoidCallback? onAction;

  static const double _iconSize = 40;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color foreground) = switch (tone) {
      VxTone.mint => (VxColors.mint, VxColors.ink),
      VxTone.blue => (VxColors.onBlueMuted, VxColors.ink),
      VxTone.neutral => (VxColors.onBlueFaint, VxColors.onBlue),
      VxTone.alert => (VxColors.error, VxColors.onBlue),
    };
    return Row(
      children: <Widget>[
        Container(
          width: _iconSize,
          height: _iconSize,
          decoration: BoxDecoration(color: background, shape: BoxShape.circle),
          child: Icon(icon, size: 18, color: foreground),
        ),
        const SizedBox(width: VxSpacing.medium),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: VxTextStyles.itemTitle.copyWith(color: VxColors.onBlue)),
              ...subtitle.match(
                () => const <Widget>[],
                (String subtitle) => <Widget>[
                  const SizedBox(height: 2),
                  Text(subtitle, style: VxTextStyles.detail.copyWith(color: VxColors.onBlueMuted)),
                ],
              ),
            ],
          ),
        ),
        ...action.match(
          () => const <Widget>[],
          (VxToastAction action) => <Widget>[
            const SizedBox(width: VxSpacing.small),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: VxColors.mint,
                minimumSize: const Size(0, VxSpacing.tapTarget),
                textStyle: VxTextStyles.button,
                padding: const EdgeInsets.symmetric(horizontal: VxSpacing.small),
              ),
              onPressed: () {
                onAction?.call();
                action.onPressed();
              },
              child: Text(action.label),
            ),
          ],
        ),
      ],
    );
  }
}
