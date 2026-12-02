import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core/presentation/failure_message.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/appreciations/domain/rules/appreciation_rules.dart';
import 'package:voxo/features/dictation/presentation/bloc/dictation_cubit.dart';

class DictationLiveView extends StatelessWidget {
  const DictationLiveView({required this.active, required this.limit, super.key});

  final DictationActive active;
  final Option<int> limit;

  String _time(Duration elapsed) =>
      '${elapsed.inMinutes.toString().padLeft(2, '0')}:${(elapsed.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final String text = appendDictation(active.confirmed, active.pending);
    final int count = characterCount(text);
    final bool empty = text.isEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Flexible(
          child: SingleChildScrollView(
            child: VxTranscriptCard(
              label: t.dictation.live,
              counter: limit.match(
                () => count < 2 ? t.dictation.character(count: count) : t.dictation.characters(count: count),
                (int limit) => t.dictation.charactersOfLimit(count: count, limit: limit),
              ),
              confirmedText: empty
                  ? ''
                  : active.confirmed.isEmpty
                  ? ''
                  : '${active.confirmed} ',
              pendingText: empty ? t.dictation.placeholder : active.pending,
            ),
          ),
        ),
        ...active.interruption.match(
          () => const <Widget>[],
          (AppFailure failure) => <Widget>[
            const SizedBox(height: VxSpacing.medium),
            Text(
              failureMessage(failure),
              textAlign: TextAlign.center,
              style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted),
            ),
          ],
        ),
        const Spacer(),
        VxWaveform(active: active.listening),
        const SizedBox(height: VxSpacing.small),
        Text(
          active.listening
              ? t.dictation.listening(time: _time(active.elapsed))
              : t.dictation.paused(time: _time(active.elapsed)),
          textAlign: TextAlign.center,
          style: VxTextStyles.chip.copyWith(color: VxColors.onBlue),
        ),
      ],
    );
  }
}
