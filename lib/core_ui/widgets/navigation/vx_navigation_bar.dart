import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxNavigationBar extends StatelessWidget {
  const VxNavigationBar({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<VxNavigationItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => NavigationBarTheme(
    data: NavigationBarThemeData(
      backgroundColor: VxColors.surface,
      indicatorColor: VxColors.blueSoft,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (Set<WidgetState> states) => VxTextStyles.navigation.copyWith(
          color: states.contains(WidgetState.selected) ? VxColors.blue : VxColors.secondaryText,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (Set<WidgetState> states) => IconThemeData(
          size: 20,
          color: states.contains(WidgetState.selected) ? VxColors.blue : VxColors.secondaryText,
        ),
      ),
    ),
    child: DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: VxColors.line)),
      ),
      child: NavigationBar(
        height: 64,
        selectedIndex: selectedIndex,
        onDestinationSelected: onSelected,
        destinations: <Widget>[
          for (final VxNavigationItem item in items) NavigationDestination(icon: Icon(item.icon), label: item.label),
        ],
      ),
    ),
  );
}
