import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

class AccountProfile extends StatelessWidget {
  const AccountProfile({required this.account, super.key});

  final Account account;

  @override
  Widget build(BuildContext context) => Column(
    children: <Widget>[
      const SizedBox(height: VxSpacing.large),
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(shape: BoxShape.circle, color: VxColors.mint.withValues(alpha: 0.4)),
        child: VxAvatar(initials: account.initials, size: VxSpacing.avatarProfile, onBlue: true),
      ),
      const SizedBox(height: VxSpacing.medium),
      Text(
        account.name.getOrElse(() => t.account.noName),
        textAlign: TextAlign.center,
        style: VxTextStyles.title.copyWith(color: VxColors.onBlue),
      ),
      const SizedBox(height: VxSpacing.extraSmall),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Icon(VxIcons.email, size: 16, color: VxColors.onBlueMuted),
          const SizedBox(width: VxSpacing.small),
          Flexible(
            child: Text(
              account.email,
              style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ],
  );
}
