import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/presentation/bloc/forgot_password_cubit.dart';

class ForgotPasswordSentActions extends StatelessWidget {
  const ForgotPasswordSentActions({required this.resendIn, super.key});

  final Duration resendIn;

  String get _remaining => '${resendIn.inMinutes}:${(resendIn.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      FilledButton(
        style: VxTheme.mintButton,
        onPressed: () => const SignInPageRoute().go(context),
        child: Text(t.auth.backToSignIn),
      ),
      const SizedBox(height: VxSpacing.fieldGap),
      OutlinedButton.icon(
        style: VxTheme.onBlueOutlinedButton,
        onPressed: resendIn == Duration.zero ? context.read<ForgotPasswordCubit>().resend : null,
        icon: const Icon(VxIcons.restart, size: 18),
        label: Text(t.auth.resend),
      ),
      if (resendIn > Duration.zero) ...<Widget>[
        const SizedBox(height: VxSpacing.fieldGap),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(VxIcons.clock, size: 16, color: VxColors.onBlueMuted),
            const SizedBox(width: VxSpacing.small),
            Text.rich(
              TextSpan(
                children: <InlineSpan>[
                  TextSpan(text: t.auth.resendAvailableIn),
                  TextSpan(
                    text: _remaining,
                    style: const TextStyle(color: VxColors.onBlue, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              style: VxTextStyles.detail.copyWith(color: VxColors.onBlueMuted),
            ),
          ],
        ),
      ],
    ],
  );
}
