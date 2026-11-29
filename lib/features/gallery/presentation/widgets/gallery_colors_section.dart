import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_swatch.dart';

class GalleryColorsSection extends StatelessWidget {
  const GalleryColorsSection({super.key});

  static const List<Color> _colors = <Color>[
    VxColors.blue,
    VxColors.blueDeep,
    VxColors.blueSoft,
    VxColors.mint,
    VxColors.mintSoft,
    VxColors.mintDeep,
    VxColors.ink,
    VxColors.secondaryText,
    VxColors.background,
    VxColors.error,
  ];

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.colors,
    children: <Widget>[
      Wrap(
        spacing: VxSpacing.small,
        runSpacing: VxSpacing.small,
        children: <Widget>[for (final Color color in _colors) GallerySwatch(color: color)],
      ),
      const Align(alignment: Alignment.centerLeft, child: VxLogo()),
    ],
  );
}
