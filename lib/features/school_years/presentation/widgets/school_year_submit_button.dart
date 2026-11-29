import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/features/school_years/presentation/bloc/school_year_cubit.dart';

class SchoolYearSubmitButton extends StatelessWidget {
  const SchoolYearSubmitButton({required this.form, super.key});

  final SchoolYearForm form;

  @override
  Widget build(BuildContext context) {
    final SchoolYearCubit cubit = context.read<SchoolYearCubit>();
    return FilledButton(
      onPressed: cubit.canSubmit(form) ? () => cubit.submit(form) : null,
      child: Text(t.schoolYears.submit),
    );
  }
}
