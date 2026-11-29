import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxOptionCard extends StatelessWidget {
  const VxOptionCard({
    required this.title,
    required this.selected,
    required this.onSelected,
    this.subtitle = const None(),
    this.icon = const None(),
    super.key,
  });

  final String title;
  final Option<String> subtitle;
  final Option<IconData> icon;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: Material(
      color: VxColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: VxRadius.card,
        side: BorderSide(color: selected ? VxColors.blue : VxColors.line, width: selected ? 1.5 : 1),
      ),
      child: InkWell(
        customBorder: const RoundedRectangleBorder(borderRadius: VxRadius.card),
        onTap: onSelected,
        child: Padding(
          padding: const EdgeInsets.all(VxSpacing.fieldGap),
          child: Row(
            children: <Widget>[
              ...icon.match(
                () => const <Widget>[],
                (IconData icon) => <Widget>[
                  VxIconTile(icon: icon, tone: selected ? VxTone.mint : VxTone.neutral),
                  const SizedBox(width: VxSpacing.small),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title, style: VxTextStyles.itemTitle),
                    ...subtitle.match(
                      () => const <Widget>[],
                      (String subtitle) => <Widget>[Text(subtitle, style: VxTextStyles.caption)],
                    ),
                  ],
                ),
              ),
              ...icon.match(() => <Widget>[VxRadioDot(selected: selected)], (_) => const <Widget>[]),
            ],
          ),
        ),
      ),
    ),
  );
}
