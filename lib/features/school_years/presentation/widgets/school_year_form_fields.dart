import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/school_years/domain/rules/school_year_rules.dart';
import 'package:voxo/features/school_years/presentation/bloc/school_year_cubit.dart';
import 'package:voxo/features/school_years/presentation/widgets/school_year_period_kind_choice.dart';

class SchoolYearFormFields extends StatelessWidget {
  const SchoolYearFormFields({required this.form, super.key});

  final SchoolYearForm form;

  @override
  Widget build(BuildContext context) {
    final SchoolYearCubit cubit = context.read<SchoolYearCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VxTextField(
          label: t.schoolYears.label,
          hint: Some(t.schoolYears.labelHint),
          initialValue: form.label,
          autocorrect: false,
          onChanged: Some((String label) => cubit.update(label: Some(label))),
        ),
        const SizedBox(height: VxSpacing.large),
        VxSectionTitle(title: t.schoolYears.periodKind),
        SchoolYearPeriodKindChoice(selected: form.periodKind),
        const SizedBox(height: VxSpacing.large),
        VxTextField(
          label: t.schoolYears.characterLimit,
          hint: Some(t.schoolYears.characterLimitHint),
          initialValue: form.characterLimit,
          keyboardType: TextInputType.number,
          error: isCharacterLimitInput(form.characterLimit)
              ? const None()
              : Some(
                  t.schoolYears.characterLimitError(minimum: minimumCharacterLimit, maximum: maximumCharacterLimit),
                ),
          onChanged: Some((String limit) => cubit.update(characterLimit: Some(limit))),
        ),
      ],
    );
  }
}
