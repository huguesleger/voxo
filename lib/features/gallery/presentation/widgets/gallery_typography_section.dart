import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';

class GalleryTypographySection extends StatelessWidget {
  const GalleryTypographySection({super.key});

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.typography,
    children: <Widget>[
      VxHighlightCard(child: Text(t.welcome.title, style: VxTextStyles.display)),
      Text(t.gallery.sampleHeadline, style: VxTextStyles.headline),
      Text(t.gallery.sampleTitle, style: VxTextStyles.title),
      Text(t.gallery.sampleBody, style: VxTextStyles.reading),
      Text(t.gallery.sampleBody, style: VxTextStyles.body),
      Text(t.gallery.sampleDetail, style: VxTextStyles.detail),
    ],
  );
}
