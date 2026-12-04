import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';

abstract final class VxToast {
  static const Duration duration = Duration(seconds: 3);
  static const Duration durationWithAction = Duration(seconds: 5);

  static void show(
    BuildContext context, {
    required String title,
    required IconData icon,
    VxTone tone = VxTone.mint,
    Option<String> subtitle = const None(),
    Option<VxToastAction> action = const None(),
  }) => showOn(
    ScaffoldMessenger.of(context),
    title: title,
    icon: icon,
    tone: tone,
    subtitle: subtitle,
    action: action,
  );

  static void showOn(
    ScaffoldMessengerState messenger, {
    required String title,
    required IconData icon,
    VxTone tone = VxTone.mint,
    Option<String> subtitle = const None(),
    Option<VxToastAction> action = const None(),
  }) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: VxToastContent(
            title: title,
            icon: icon,
            tone: tone,
            subtitle: subtitle,
            action: action,
            onAction: messenger.hideCurrentSnackBar,
          ),
          backgroundColor: VxColors.ink,
          behavior: SnackBarBehavior.floating,
          elevation: 8,
          padding: const EdgeInsets.fromLTRB(VxSpacing.medium, VxSpacing.medium, VxSpacing.small, VxSpacing.medium),
          shape: const RoundedRectangleBorder(borderRadius: VxRadius.highlight),
          duration: action.match(() => duration, (_) => durationWithAction),
        ),
      );
  }
}
