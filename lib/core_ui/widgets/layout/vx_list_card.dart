import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxListCard extends StatelessWidget {
  const VxListCard({
    required this.title,
    this.subtitle = const None(),
    this.subtitleLeading = const None(),
    this.subtitleTrailing = const None(),
    this.titleTrailing = const None(),
    this.titleEnd = const None(),
    this.leading = const None(),
    this.trailing = const None(),
    this.bottom = const None(),
    this.onTap = const None(),
    this.onLongPress = const None(),
    this.selected = false,
    super.key,
  });

  final String title;
  final Option<String> subtitle;
  final Option<Widget> subtitleLeading;
  final Option<Widget> subtitleTrailing;
  final Option<Widget> titleTrailing;
  final Option<Widget> titleEnd;
  final Option<Widget> leading;
  final Option<Widget> trailing;
  final Option<Widget> bottom;
  final Option<VoidCallback> onTap;
  final Option<VoidCallback> onLongPress;
  final bool selected;

  @override
  Widget build(BuildContext context) => Material(
    color: VxColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: VxRadius.card,
      side: selected ? const BorderSide(color: VxColors.blue, width: 2) : const BorderSide(color: VxColors.line),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap.toNullable(),
      onLongPress: onLongPress.toNullable(),
      child: Padding(
        padding: const EdgeInsets.all(VxSpacing.fieldGap),
        child: Row(
          children: <Widget>[
            ...leading.match(
              () => const <Widget>[],
              (Widget leading) => <Widget>[leading, const SizedBox(width: VxSpacing.fieldGap)],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Row(
                          children: <Widget>[
                            Flexible(
                              child: Text(
                                title,
                                style: VxTextStyles.itemTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            ...titleTrailing.match(
                              () => const <Widget>[],
                              (Widget badge) => <Widget>[const SizedBox(width: VxSpacing.small), badge],
                            ),
                          ],
                        ),
                      ),
                      ...titleEnd.match(
                        () => const <Widget>[],
                        (Widget end) => <Widget>[const SizedBox(width: VxSpacing.small), end],
                      ),
                    ],
                  ),
                  ...subtitle.match(
                    () => const <Widget>[],
                    (String subtitle) => <Widget>[
                      const SizedBox(height: 2),
                      Row(
                        children: <Widget>[
                          ...subtitleLeading.match(
                            () => const <Widget>[],
                            (Widget leading) => <Widget>[leading, const SizedBox(width: VxSpacing.small)],
                          ),
                          Flexible(
                            child: Text(
                              subtitle,
                              style: VxTextStyles.detail,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          ...subtitleTrailing.match(() => const <Widget>[], (Widget trailing) => <Widget>[trailing]),
                        ],
                      ),
                    ],
                  ),
                  ...bottom.match(
                    () => const <Widget>[],
                    (Widget bottom) => <Widget>[const SizedBox(height: VxSpacing.small), bottom],
                  ),
                ],
              ),
            ),
            ...trailing.match(
              () => const <Widget>[],
              (Widget trailing) => <Widget>[const SizedBox(width: VxSpacing.small), trailing],
            ),
          ],
        ),
      ),
    ),
  );
}
