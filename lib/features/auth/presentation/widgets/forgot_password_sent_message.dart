import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ForgotPasswordSentMessage extends StatelessWidget {
  const ForgotPasswordSentMessage({required this.email, super.key});

  final String email;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      children: <InlineSpan>[
        TextSpan(text: t.auth.resetSentBefore),
        TextSpan(
          text: email,
          style: const TextStyle(color: VxColors.onBlue, fontWeight: FontWeight.w700),
        ),
        TextSpan(text: t.auth.resetSentAfter),
      ],
    ),
    textAlign: TextAlign.center,
    style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
  );
}
