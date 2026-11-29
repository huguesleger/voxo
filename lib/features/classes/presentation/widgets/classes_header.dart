import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_period_chip.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesHeader extends StatelessWidget {
  const ClassesHeader({required this.period, super.key});

  final Option<SchoolYear> period;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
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
      Row(
        children: <Widget>[
          Expanded(
            child: Semantics(header: true, child: Text(t.classes.title, style: VxTextStyles.headline)),
          ),
          ...period.match(() => const <Widget>[], (SchoolYear year) => <Widget>[ClassesPeriodChip(year: year)]),
        ],
      ),
    ],
  );
}
