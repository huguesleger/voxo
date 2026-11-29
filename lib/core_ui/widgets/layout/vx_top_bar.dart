import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxTopBar extends StatelessWidget {
  const VxTopBar({
    required this.title,
    this.subtitle = const None(),
    this.onBack = const None(),
    this.actions = const <Widget>[],
    this.onBlue = false,
    super.key,
  });

  final String title;
  final Option<String> subtitle;
  final Option<VoidCallback> onBack;
  final List<Widget> actions;
  final bool onBlue;

  @override
  Widget build(BuildContext context) {
    final Color titleColor = onBlue ? VxColors.onBlue : VxColors.ink;
    final Color subtitleColor = onBlue ? VxColors.onBlueMuted : VxColors.secondaryText;
    return Row(
      children: <Widget>[
        ...onBack.match(
          () => const <Widget>[],
          (VoidCallback onBack) => <Widget>[
            VxRoundIconButton(
              icon: VxIcons.back,
              onPressed: onBack,
              style: onBlue ? VxRoundIconStyle.onBlue : VxRoundIconStyle.outlined,
            ),
            const SizedBox(width: VxSpacing.fieldGap),
          ],
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Semantics(
                header: true,
                child: Text(title, style: VxTextStyles.headline.copyWith(color: titleColor)),
              ),
              ...subtitle.match(
                () => const <Widget>[],
                (String subtitle) => <Widget>[
                  Text(subtitle, style: VxTextStyles.caption.copyWith(color: subtitleColor)),
                ],
              ),
            ],
          ),
        ),
        for (final Widget action in actions)
          Padding(
            padding: const EdgeInsets.only(left: VxSpacing.small),
            child: action,
          ),
      ],
    );
  }
}
