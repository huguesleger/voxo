import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_candidate.dart';
import 'package:voxo/features/roster_import/presentation/widgets/roster_candidate_card.dart';

class RosterCandidateList extends StatelessWidget {
  const RosterCandidateList({required this.candidates, super.key});

  final List<RosterCandidate> candidates;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      for (final RosterCandidate candidate in candidates)
        Padding(
          padding: const EdgeInsets.only(bottom: VxSpacing.small),
          child: RosterCandidateCard(candidate: candidate),
        ),
    ],
  );
}
