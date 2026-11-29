import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ForgotPasswordSentContent extends StatelessWidget {
  const ForgotPasswordSentContent({required this.email, super.key});

  final String email;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      const VxIconBadge(icon: VxIcons.emailSent),
      const SizedBox(height: VxSpacing.large),
      Semantics(
        liveRegion: true,
        child: Text(
          t.auth.resetSentMessage(email: email),
          textAlign: TextAlign.center,
          style: VxTextStyles.body,
        ),
      ),
    ],
  );
}
