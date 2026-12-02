import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxTranscriptCard extends StatefulWidget {
  const VxTranscriptCard({
    required this.label,
    required this.counter,
    required this.confirmedText,
    required this.pendingText,
    super.key,
  });

  final String label;
  final String counter;
  final String confirmedText;
  final String pendingText;

  @override
  State<VxTranscriptCard> createState() => _VxTranscriptCardState();
}

class _VxTranscriptCardState extends State<VxTranscriptCard> {
  final ScrollController _scroll = ScrollController();

  @override
  void didUpdateWidget(VxTranscriptCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.confirmedText != widget.confirmedText || oldWidget.pendingText != widget.pendingText) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _followEnd());
    }
  }

  void _followEnd() {
    if (_scroll.hasClients) {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: VxColors.blueDeep, borderRadius: VxRadius.card),
    child: Padding(
      padding: const EdgeInsets.all(VxSpacing.medium),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(widget.label.toUpperCase(), style: VxTextStyles.overline.copyWith(color: VxColors.mint)),
              ),
              Text(widget.counter, style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted)),
            ],
          ),
          const SizedBox(height: VxSpacing.fieldGap),
          Flexible(
            child: SingleChildScrollView(
              controller: _scroll,
              child: Semantics(
                liveRegion: true,
                child: Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(text: widget.confirmedText),
                      TextSpan(
                        text: widget.pendingText,
                        style: const TextStyle(color: VxColors.onBlueFaint),
                      ),
                      const TextSpan(
                        text: '|',
                        style: TextStyle(color: VxColors.mint),
                      ),
                    ],
                  ),
                  style: VxTextStyles.transcript,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
