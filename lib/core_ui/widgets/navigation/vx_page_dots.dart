import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

const double _dot = 8;
const double _activeDot = 24;
const Duration _move = Duration(milliseconds: 200);

class VxPageDots extends StatelessWidget {
  const VxPageDots({required this.count, required this.current, super.key});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (int index = 0; index < count; index++)
          AnimatedContainer(
            duration: _move,
            margin: const EdgeInsets.symmetric(horizontal: VxSpacing.extraSmall),
            width: index == current ? _activeDot : _dot,
            height: _dot,
            decoration: BoxDecoration(
              color: index == current ? VxColors.mint : VxColors.onBlueFaint,
              borderRadius: BorderRadius.circular(_dot / 2),
            ),
          ),
      ],
    ),
  );
}
