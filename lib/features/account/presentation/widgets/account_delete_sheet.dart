import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class AccountDeleteSheet extends StatefulWidget {
  const AccountDeleteSheet({super.key});

  @override
  State<AccountDeleteSheet> createState() => _AccountDeleteSheetState();
}

class _AccountDeleteSheetState extends State<AccountDeleteSheet> {
  String _password = '';

  @override
  Widget build(BuildContext context) => VxBottomSheet(
    title: t.account.deleteTitle,
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(t.account.deleteExplanation, style: VxTextStyles.body),
          const SizedBox(height: VxSpacing.medium),
          VxInfoBanner(message: t.account.deleteWarning),
          const SizedBox(height: VxSpacing.large),
          VxPasswordField(
            label: t.account.password,
            hint: t.account.passwordHint,
            showLabel: t.auth.showPassword,
            hideLabel: t.auth.hidePassword,
            onChanged: (String value) => setState(() => _password = value),
          ),
          const SizedBox(height: VxSpacing.large),
          FilledButton(
            style: VxTheme.dangerButton,
            onPressed: _password.isEmpty ? null : () => Navigator.of(context).pop<String>(_password),
            child: Text(t.account.deleteConfirm),
          ),
          const SizedBox(height: VxSpacing.small),
          TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.account.cancel)),
        ],
      ),
    ),
  );
}
