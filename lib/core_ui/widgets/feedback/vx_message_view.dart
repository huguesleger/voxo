import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxMessageView extends StatelessWidget {
  const VxMessageView({
    required this.message,
    this.title = const None(),
    this.icon = const None(),
    this.action = const None(),
    this.placement = VxMessagePlacement.card,
    super.key,
  });

  final String message;
  final Option<String> title;
  final Option<IconData> icon;
  final Option<VxMessageAction> action;
  final VxMessagePlacement placement;

  @override
  Widget build(BuildContext context) {
    final TextAlign align = switch (placement) {
      VxMessagePlacement.card => TextAlign.start,
      VxMessagePlacement.tab => TextAlign.center,
    };
    final Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ...icon.match(
          () => const <Widget>[],
          (IconData icon) => <Widget>[VxIconBadge(icon: icon), const SizedBox(height: VxSpacing.large)],
        ),
        ...title.match(
          () => const <Widget>[],
          (String title) => <Widget>[
            Text(title, textAlign: align, style: VxTextStyles.sectionTitle),
            const SizedBox(height: VxSpacing.small),
          ],
        ),
        Text(message, textAlign: align, style: VxTextStyles.body),
        ...action.match(
          () => const <Widget>[],
          (VxMessageAction action) => <Widget>[
            const SizedBox(height: VxSpacing.large),
            FilledButton(onPressed: action.onPressed, child: Text(action.label)),
          ],
        ),
      ],
    );
    return switch (placement) {
      VxMessagePlacement.card => VxCard(child: content),
      VxMessagePlacement.tab => Padding(
        padding: const EdgeInsets.symmetric(vertical: VxSpacing.extraLarge, horizontal: VxSpacing.small),
        child: content,
      ),
    };
  }
}
