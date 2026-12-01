import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class MainShell extends StatelessWidget {
  const MainShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: navigationShell,
    bottomNavigationBar: VxNavigationBar(
      selectedIndex: navigationShell.currentIndex,
      onSelected: (int index) =>
          navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex),
      destinations: <VxNavigationDestination>[
        (icon: VxIcons.classes, label: t.shell.classes),
        (icon: VxIcons.download, label: t.shell.export),
        (icon: VxIcons.settings, label: t.shell.settings),
      ],
    ),
  );
}
