import 'package:flutter/material.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_candidate.dart';
import 'package:voxo/features/roster_import/domain/rules/roster_rules.dart';
import 'package:voxo/features/roster_import/presentation/bloc/roster_import_cubit.dart';
import 'package:voxo/features/roster_import/presentation/widgets/roster_candidate_list.dart';
import 'package:voxo/features/roster_import/presentation/widgets/roster_summary.dart';

class RosterPreviewView extends StatelessWidget {
  const RosterPreviewView({required this.preview, super.key});

  final RosterPreview preview;

  @override
  Widget build(BuildContext context) {
    final List<RosterCandidate> candidates = rosterCandidates(preview.drafts, preview.existing);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ...preview.failure.match(
          () => const <Widget>[],
          (AppFailure failure) => <Widget>[FailureView(failure: failure), const SizedBox(height: VxSpacing.medium)],
        ),
        RosterSummary(candidates: candidates),
        const SizedBox(height: VxSpacing.small),
        RosterCandidateList(candidates: candidates),
      ],
    );
  }
}
