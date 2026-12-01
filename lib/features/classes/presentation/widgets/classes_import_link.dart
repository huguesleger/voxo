import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/classes/domain/entities/school_class.dart';
import 'package:voxo/features/school_years/domain/entities/school_year.dart';

class ClassesImportLink extends StatelessWidget {
  const ClassesImportLink({required this.year, required this.schoolClass, super.key});

  final SchoolYearId year;
  final ClassId schoolClass;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Text(t.classes.separator, style: VxTextStyles.detail),
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => RosterImportPageRoute(yearId: year.value, classId: schoolClass.value).push<void>(context),
        child: Text(
          t.classes.importList,
          style: VxTextStyles.detail.copyWith(color: VxColors.blue, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}
