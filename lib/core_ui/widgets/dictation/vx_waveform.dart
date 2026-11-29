import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxWaveform extends StatefulWidget {
  const VxWaveform({required this.active, this.height = 44, this.barCount = 31, super.key});

  final bool active;
  final double height;
  final int barCount;

  @override
  State<VxWaveform> createState() => _VxWaveformState();
}

class _VxWaveformState extends State<VxWaveform> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(VxWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() => widget.active ? _controller.repeat() : _controller.stop();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _barHeight(int index, double phase) {
    final double centre = 1 - (index - widget.barCount / 2).abs() / (widget.barCount / 2);
    final double wave = (math.sin(index * 0.9 + phase * 2 * math.pi) + 1) / 2;
    return widget.height * (0.15 + 0.85 * centre * (0.35 + 0.65 * wave));
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, Widget? child) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (int index = 0; index < widget.barCount; index++)
              Container(
                width: 3,
                height: _barHeight(index, _controller.value),
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                decoration: const BoxDecoration(color: VxColors.mint, borderRadius: VxRadius.pill),
              ),
          ],
        ),
      ),
    ),
  );
}
