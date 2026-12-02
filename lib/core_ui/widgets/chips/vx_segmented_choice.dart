import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

typedef VxSegment = ({IconData icon, String label, String detail});

class VxSegmentedChoice extends StatelessWidget {
  const VxSegmentedChoice({
    required this.segments,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<VxSegment> segments;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: VxColors.neutralSoft, borderRadius: VxRadius.card),
    child: Padding(
      padding: const EdgeInsets.all(VxSpacing.extraSmall),
      child: Row(
        children: <Widget>[
          for (final (int index, VxSegment segment) in segments.indexed)
            Expanded(
              child: Semantics(
                button: true,
                selected: index == selectedIndex,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSelected(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: VxSpacing.fieldGap),
                    decoration: BoxDecoration(
                      color: index == selectedIndex ? VxColors.surface : VxColors.neutralSoft,
                      borderRadius: VxRadius.field,
                      boxShadow: index == selectedIndex ? VxShadows.floating : const <BoxShadow>[],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          segment.icon,
                          size: 18,
                          color: index == selectedIndex ? VxColors.mintDeep : VxColors.secondaryText,
                        ),
                        const SizedBox(width: VxSpacing.small),
                        Flexible(
                          child: Text.rich(
                            TextSpan(
                              children: <InlineSpan>[
                                TextSpan(
                                  text: segment.label,
                                  style: VxTextStyles.itemTitle.copyWith(
                                    color: index == selectedIndex ? VxColors.ink : VxColors.secondaryText,
                                  ),
                                ),
                                TextSpan(text: '  ${segment.detail}', style: VxTextStyles.detail),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
