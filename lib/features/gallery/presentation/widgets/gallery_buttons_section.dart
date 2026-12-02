import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';

class GalleryButtonsSection extends StatelessWidget {
  const GalleryButtonsSection({super.key});

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.buttons,
    children: <Widget>[
      FilledButton.icon(
        onPressed: () {},
        icon: const Icon(VxIcons.download, size: 18),
        label: Text(t.gallery.primaryAction),
      ),
      FilledButton(style: VxTheme.mintButton, onPressed: () {}, child: Text(t.gallery.mintAction)),
      Row(
        children: <Widget>[
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(VxIcons.restart, size: 16),
              label: Text(t.gallery.outlinedAction),
            ),
          ),
          const SizedBox(width: VxSpacing.small),
          Expanded(
            child: TextButton(onPressed: () {}, child: Text(t.gallery.textAction)),
          ),
        ],
      ),
      FilledButton(style: VxTheme.dangerButton, onPressed: () {}, child: Text(t.gallery.dangerAction)),
      TextButton.icon(
        style: VxTheme.dangerTextButton,
        onPressed: () {},
        icon: const Icon(VxIcons.delete, size: 18),
        label: Text(t.gallery.dangerTextAction),
      ),
      VxActionBar(
        title: t.gallery.nextTitle,
        subtitle: Some(t.gallery.nextSubtitle),
        icon: VxIcons.microphone,
        onPressed: () {},
      ),
      VxActionBar(
        title: t.gallery.nextTitle,
        subtitle: Some(t.gallery.nextSubtitle),
        icon: VxIcons.microphone,
        onPressed: () {},
        enabled: false,
      ),
      Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          VxRoundIconButton(icon: VxIcons.back, onPressed: () {}),
          VxRoundIconButton(icon: VxIcons.download, onPressed: () {}, style: VxRoundIconStyle.filled),
          VxRoundIconButton(icon: VxIcons.microphone, onPressed: () {}, style: VxRoundIconStyle.mint),
          VxRoundIconButton(icon: VxIcons.settings, onPressed: () {}),
          VxSelectChip(label: t.gallery.period, onPressed: () {}),
        ],
      ),
    ],
  );
}
