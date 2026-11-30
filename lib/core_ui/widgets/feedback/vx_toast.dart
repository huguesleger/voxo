import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

abstract final class VxToast {
  static void show(BuildContext context, String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message, style: VxTextStyles.chip.copyWith(color: VxColors.onBlue)),
        backgroundColor: VxColors.ink,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: VxRadius.field),
        duration: const Duration(seconds: 2),
      ),
    );
}
