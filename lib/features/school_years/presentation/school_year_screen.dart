import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/school_years/presentation/bloc/school_year_cubit.dart';
import 'package:voxo/features/school_years/presentation/widgets/school_year_form_fields.dart';
import 'package:voxo/features/school_years/presentation/widgets/school_year_submit_button.dart';

class SchoolYearScreen extends StatelessWidget {
  const SchoolYearScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocConsumer<SchoolYearCubit, SchoolYearState>(
    listener: (BuildContext context, SchoolYearState state) => switch (state) {
      SchoolYearSaved() => Navigator.of(context).maybePop(),
      SchoolYearEditing() || SchoolYearFailed() || SchoolYearSaving() => null,
    },
    builder: (BuildContext context, SchoolYearState state) => VxPage(
      footer: switch (state) {
        SchoolYearEditing(:final SchoolYearForm form) ||
        SchoolYearFailed(:final SchoolYearForm form) => Some(SchoolYearSubmitButton(form: form)),
        SchoolYearSaving() || SchoolYearSaved() => const None(),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: VxRoundIconButton(icon: VxIcons.back, onPressed: () => Navigator.of(context).maybePop()),
          ),
          VxPageHeader(title: t.schoolYears.title, subtitle: t.schoolYears.subtitle),
          ...switch (state) {
            SchoolYearEditing(:final SchoolYearForm form) => <Widget>[SchoolYearFormFields(form: form)],
            SchoolYearFailed(:final SchoolYearForm form, :final AppFailure failure) => <Widget>[
              SchoolYearFormFields(form: form),
              const SizedBox(height: VxSpacing.medium),
              FailureView(failure: failure),
            ],
            SchoolYearSaving() || SchoolYearSaved() => const <Widget>[VxLoader()],
          },
        ],
      ),
    ),
  );
}
