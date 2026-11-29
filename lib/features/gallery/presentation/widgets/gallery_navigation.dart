import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class GalleryNavigation extends StatelessWidget {
  const GalleryNavigation({super.key});

  @override
  Widget build(BuildContext context) => VxNavigationBar(
    selectedIndex: 0,
    onSelected: (_) {},
    items: <VxNavigationItem>[
      VxNavigationItem(icon: VxIcons.classes, label: t.gallery.classes),
      VxNavigationItem(icon: VxIcons.download, label: t.gallery.exports),
      VxNavigationItem(icon: VxIcons.settings, label: t.gallery.settings),
    ],
  );
}
