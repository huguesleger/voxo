import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/roster_import/domain/entities/roster_candidate.dart';
import 'package:voxo/features/students/domain/rules/student_rules.dart';

class RosterCandidateCard extends StatelessWidget {
  const RosterCandidateCard({required this.candidate, super.key});

  final RosterCandidate candidate;

  @override
  Widget build(BuildContext context) => VxListCard(
    title: fullName(candidate.draft.firstName, candidate.draft.lastName),
    subtitle: Option<String>.of(
      candidate.draft.accommodations.join(' · '),
    ).filter((String accommodations) => accommodations.isNotEmpty),
    leading: Some(
      VxAvatar(
        initials: nameInitials(candidate.draft.firstName, candidate.draft.lastName),
        tone: candidate.duplicate ? VxTone.neutral : VxTone.mint,
      ),
    ),
    trailing: candidate.duplicate
        ? Some(VxTag(label: t.rosterImport.duplicateTag, tone: VxTone.neutral))
        : const None(),
  );
}
