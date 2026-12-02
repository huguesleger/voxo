import 'package:flutter/painting.dart';
import 'package:voxo/core_ui/foundation/vx_colors.dart';

abstract final class VxShadows {
  static final List<BoxShadow> floating = <BoxShadow>[
    BoxShadow(color: VxColors.blue.withValues(alpha: 0.14), blurRadius: 24, offset: const Offset(0, 8)),
  ];
}
