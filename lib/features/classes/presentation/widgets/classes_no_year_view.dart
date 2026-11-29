import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';

class ClassesNoYearView extends StatelessWidget {
  const ClassesNoYearView({super.key});

  @override
  Widget build(BuildContext context) => VxMessageView(
    placement: VxMessagePlacement.tab,
    icon: const Some(VxIcons.calendar),
    title: Some(t.classes.noYearTitle),
    message: t.classes.noYearMessage,
    action: Some(
      VxMessageAction(
        label: t.classes.noYearAction,
        onPressed: () => const SchoolYearPageRoute().push<void>(context),
      ),
    ),
  );
}
