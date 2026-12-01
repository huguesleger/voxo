import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

typedef VxNavigationDestination = ({IconData icon, String label});

class VxNavigationBar extends StatelessWidget {
  const VxNavigationBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<VxNavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.only(bottom: VxSpacing.small),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(VxSpacing.medium, VxSpacing.fieldGap, VxSpacing.medium, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: VxColors.surface,
          borderRadius: VxRadius.navigation,
          boxShadow: <BoxShadow>[
            BoxShadow(color: VxColors.blue.withValues(alpha: 0.18), blurRadius: 30, offset: const Offset(0, 10)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(VxSpacing.small),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              for (final (int index, VxNavigationDestination destination) in destinations.indexed)
                VxNavigationItem(
                  icon: destination.icon,
                  label: destination.label,
                  selected: index == selectedIndex,
                  onTap: () => onSelected(index),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
