import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/rules/password_rule.dart';

class AuthPasswordRules extends StatelessWidget {
  const AuthPasswordRules({required this.password, super.key});

  final String password;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: VxSpacing.small),
    child: Wrap(
      spacing: 6,
      runSpacing: 6,
      children: <Widget>[
        for (final PasswordRule rule in PasswordRule.values)
          VxCheckChip(
            label: switch (rule) {
              PasswordRule.minLength => t.auth.ruleMinLength,
              PasswordRule.digit => t.auth.ruleDigit,
              PasswordRule.uppercase => t.auth.ruleUppercase,
              PasswordRule.special => t.auth.ruleSpecial,
            },
            checked: rule.isMetBy(password),
          ),
      ],
    ),
  );
}
