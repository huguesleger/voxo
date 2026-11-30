import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/students/presentation/bloc/students_cubit.dart';
import 'package:voxo/features/students/presentation/bloc/students_filter.dart';

class StudentsFilters extends StatelessWidget {
  const StudentsFilters({required this.selected, required this.total, required this.written, super.key});

  final StudentsFilter selected;
  final int total;
  final int written;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: <Widget>[
        for (final StudentsFilter filter in StudentsFilter.values)
          Padding(
            padding: const EdgeInsets.only(right: VxSpacing.small),
            child: VxFilterChip(
              label: switch (filter) {
                StudentsFilter.all => t.students.filterAll(count: total),
                StudentsFilter.todo => t.students.filterTodo(count: total - written),
                StudentsFilter.written => t.students.filterWritten(count: written),
              },
              selected: filter == selected,
              onSelected: () => context.read<StudentsCubit>().filter(filter),
            ),
          ),
      ],
    ),
  );
}
