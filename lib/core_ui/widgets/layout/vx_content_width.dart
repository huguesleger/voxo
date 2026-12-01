import 'package:flutter/widgets.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxContentWidth extends StatelessWidget {
  const VxContentWidth({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: VxSpacing.contentWidth),
      child: child,
    ),
  );
}
