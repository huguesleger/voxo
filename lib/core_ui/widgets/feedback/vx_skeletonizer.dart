import 'package:flutter/widgets.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxSkeletonizer extends StatelessWidget {
  const VxSkeletonizer({required this.child, this.enabled = true, super.key});

  final Widget child;
  final bool enabled;

  static const Duration minDuration = Duration(milliseconds: 500);

  static const ShimmerEffect _shimmer = ShimmerEffect(
    baseColor: VxColors.neutralSoft,
    highlightColor: VxColors.surface,
    duration: Duration(milliseconds: 900),
  );

  @override
  Widget build(BuildContext context) => Skeletonizer(
    enabled: enabled,
    effect: _shimmer,
    textBoneBorderRadius: TextBoneBorderRadius(BorderRadius.circular(6)),
    child: child,
  );
}
