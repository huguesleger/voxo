import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class AppreciationCopyButton extends StatelessWidget {
  const AppreciationCopyButton({required this.text, super.key});

  final String text;

  Future<void> _copy(BuildContext context) =>
      Clipboard.setData(
        ClipboardData(text: text.trim()),
      ).then(
        (_) => context.mounted
            ? VxToast.show(
                context,
                title: t.appreciations.copied,
                icon: VxIcons.copy,
                subtitle: Some(t.appreciations.copiedDetail),
              )
            : null,
      );

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: text.trim().isEmpty ? 0.3 : 1,
    child: VxRoundIconButton(
      icon: VxIcons.copy,
      tooltip: Some(t.appreciations.copy),
      onPressed: () => text.trim().isEmpty ? null : _copy(context),
    ),
  );
}
