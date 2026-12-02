import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

abstract final class VxFieldDecoration {
  static InputDecoration onBlue(InputDecoration decoration) => decoration.copyWith(
    fillColor: VxColors.surface,
    contentPadding: const EdgeInsets.symmetric(horizontal: VxSpacing.medium, vertical: VxSpacing.medium),
    border: const OutlineInputBorder(borderRadius: VxRadius.highlight, borderSide: BorderSide.none),
    enabledBorder: const OutlineInputBorder(borderRadius: VxRadius.highlight, borderSide: BorderSide.none),
    focusedBorder: const OutlineInputBorder(
      borderRadius: VxRadius.highlight,
      borderSide: BorderSide(color: VxColors.mint, width: 2),
    ),
  );
}
