import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ClassesHeader extends StatelessWidget {
  const ClassesHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Row(
        children: <Widget>[
          const VxLogo(),
          const Spacer(),
          VxRoundIconButton(
            icon: VxIcons.settings,
            tooltip: Some(t.classes.settings),
            onPressed: () => const AccountPageRoute().push<void>(context),
          ),
        ],
      ),
      const SizedBox(height: VxSpacing.medium),
      Semantics(header: true, child: Text(t.classes.title, style: VxTextStyles.headline)),
    ],
  );
}
