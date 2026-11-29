import 'package:flutter/painting.dart';
import 'package:voxo/core_ui/foundation/vx_colors.dart';

enum VxTone { blue, mint, neutral }

extension VxToneColors on VxTone {
  Color get surface => switch (this) {
    VxTone.blue => VxColors.blueSoft,
    VxTone.mint => VxColors.mintSoft,
    VxTone.neutral => VxColors.neutralSoft,
  };

  Color get foreground => switch (this) {
    VxTone.blue => VxColors.blue,
    VxTone.mint => VxColors.mintDeep,
    VxTone.neutral => VxColors.secondaryText,
  };

  Color get strong => switch (this) {
    VxTone.blue => VxColors.blue,
    VxTone.mint => VxColors.mint,
    VxTone.neutral => VxColors.placeholder,
  };
}
