import 'package:flutter/widgets.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxStatusDot extends StatelessWidget {
  const VxStatusDot({required this.tone, super.key});

  final VxTone tone;

  @override
  Widget build(BuildContext context) => Container(
    width: VxSpacing.small,
    height: VxSpacing.small,
    decoration: BoxDecoration(color: tone.strong, shape: BoxShape.circle),
  );
}
