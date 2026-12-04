import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxEmptyState extends StatelessWidget {
  const VxEmptyState({
    required this.illustration,
    required this.title,
    required this.message,
    this.action = const None(),
    super.key,
  });

  final SvgGenImage illustration;
  final String title;
  final String message;
  final Option<Widget> action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(VxSpacing.small, VxSpacing.extraLarge * 2, VxSpacing.small, VxSpacing.large),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Center(child: ExcludeSemantics(child: illustration.svg(height: 170))),
        const SizedBox(height: VxSpacing.large),
        Semantics(
          header: true,
          child: Text(title, textAlign: TextAlign.center, style: VxTextStyles.headline),
        ),
        const SizedBox(height: VxSpacing.small),
        Text(
          message,
          textAlign: TextAlign.center,
          style: VxTextStyles.body.copyWith(color: VxColors.secondaryText),
        ),
        ...action.match(
          () => const <Widget>[],
          (Widget action) => <Widget>[
            const SizedBox(height: VxSpacing.large),
            Center(child: action),
          ],
        ),
      ],
    ),
  );
}
