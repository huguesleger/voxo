import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';

class AppreciationCounter extends StatelessWidget {
  const AppreciationCounter({required this.text, required this.limit, super.key});

  final String text;
  final Option<int> limit;

  @override
  Widget build(BuildContext context) => VxTag(
    label: limit.match(
      () => t.dictation.characters(count: characterCount(text)),
      (int limit) => t.dictation.charactersOfLimit(count: characterCount(text), limit: limit),
    ),
    tone: isOverLimit(text, limit) ? VxTone.alert : VxTone.mint,
  );
}
