import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/presentation/widgets/classes_header.dart';

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) => VxPage(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const ClassesHeader(),
        const SizedBox(height: VxSpacing.large),
        VxMessageView(
          placement: VxMessagePlacement.tab,
          icon: const Some(VxIcons.classes),
          title: Some(t.classes.emptyTitle),
          message: t.classes.emptyMessage,
        ),
      ],
    ),
  );
}
