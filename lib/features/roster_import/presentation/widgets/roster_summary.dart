import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_candidate.dart';
import 'package:voxo/features/roster_import/domain/rules/roster_rules.dart';

class RosterSummary extends StatelessWidget {
  const RosterSummary({required this.candidates, super.key});

  final List<RosterCandidate> candidates;

  @override
  Widget build(BuildContext context) {
    final int added = newDrafts(candidates).length;
    final int duplicates = candidates.length - added;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(switch (added) {
          0 => t.rosterImport.summaryZero,
          1 => t.rosterImport.summarySingle,
          _ => t.rosterImport.summarySeveral(count: added),
        }, style: VxTextStyles.sectionTitle),
        if (duplicates > 0) Text(t.rosterImport.duplicates(count: duplicates), style: VxTextStyles.detail),
      ],
    );
  }
}
