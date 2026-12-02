import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ExportHeader extends StatelessWidget {
  const ExportHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      if (Navigator.of(context).canPop()) ...<Widget>[
        Row(
          children: <Widget>[
            VxRoundIconButton(
              icon: VxIcons.back,
              style: VxRoundIconStyle.onBlue,
              size: VxSpacing.tapTarget + 6,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
        ),
        const SizedBox(height: VxSpacing.large),
      ],
      Semantics(header: true, child: Text(t.export.title, style: VxTextStyles.display)),
      const SizedBox(height: VxSpacing.small),
      Text(t.export.subtitle, style: VxTextStyles.body.copyWith(color: VxColors.onBlueMuted)),
    ],
  );
}
