import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_buttons_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_colors_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_dictation_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_export_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_feedback_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_lists_section.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_navigation.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_typography_section.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) => VxPage(
    navigation: const Some(GalleryNavigation()),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VxTopBar(
          title: t.gallery.title,
          subtitle: Some(t.gallery.subtitle),
          onBack: Some(() => Navigator.of(context).maybePop()),
        ),
        const SizedBox(height: VxSpacing.large),
        const GalleryColorsSection(),
        const GalleryTypographySection(),
        const GalleryButtonsSection(),
        const GalleryListsSection(),
        const GalleryDictationSection(),
        const GalleryExportSection(),
        const GalleryFeedbackSection(),
      ],
    ),
  );
}
