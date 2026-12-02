import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class AccountProfile extends StatelessWidget {
  const AccountProfile({required this.initials, required this.name, required this.email, super.key});

  final String initials;
  final String name;
  final String email;

  @override
  Widget build(BuildContext context) => Column(
    children: <Widget>[
      const SizedBox(height: VxSpacing.large),
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(shape: BoxShape.circle, color: VxColors.mint.withValues(alpha: 0.4)),
        child: VxAvatar(initials: initials, size: VxSpacing.avatarProfile, onBlue: true),
      ),
      const SizedBox(height: VxSpacing.medium),
      Text(
        name,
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
              email,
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
