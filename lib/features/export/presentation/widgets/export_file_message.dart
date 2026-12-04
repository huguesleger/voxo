import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ExportFileMessage extends StatelessWidget {
  const ExportFileMessage({required this.className, super.key});

  final Option<String> className;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      children: <TextSpan>[
        TextSpan(text: className.match(() => t.export.readyStartAll, (_) => t.export.readyStartClass)),
        TextSpan(
          text: className.getOrElse(() => t.export.readyAll),
          style: VxTextStyles.body.copyWith(color: VxColors.onBlue, fontWeight: FontWeight.w700),
        ),
        TextSpan(text: t.export.readyEnd),
      ],
    ),
    textAlign: TextAlign.center,
    style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
  );
}
