import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      FilledButton(
        style: VxTheme.mintButton,
        onPressed: () => const RegisterPageRoute().push<void>(context),
        child: Text(t.welcome.start),
      ),
      const SizedBox(height: VxSpacing.small),
      TextButton(
        style: VxTheme.onBlueTextButton,
        onPressed: () => const SignInPageRoute().push<void>(context),
        child: Text(t.welcome.haveAccount),
      ),
    ],
  );
}
