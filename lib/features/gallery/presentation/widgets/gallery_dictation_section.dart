import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';

class GalleryDictationSection extends StatelessWidget {
  const GalleryDictationSection({super.key});

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.dictation,
    children: <Widget>[
      VxHighlightCard(
        child: Column(
          children: <Widget>[
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: VxTranscriptCard(
                label: t.gallery.live,
                counter: t.gallery.count,
                confirmedText: t.gallery.confirmed,
                pendingText: t.gallery.pending,
              ),
            ),
            const SizedBox(height: VxSpacing.large),
            const VxWaveform(active: true),
            const SizedBox(height: VxSpacing.large),
            const VxBrandTopBar(),
            const SizedBox(height: VxSpacing.large),
            VxCloseTopBar(title: t.gallery.closeTitle, closeLabel: t.gallery.closeLabel, onClose: () {}),
            const SizedBox(height: VxSpacing.large),
            const VxPageDots(count: 3, current: 1),
            const SizedBox(height: VxSpacing.large),
            VxHeroPanel(
              children: <Widget>[
                VxFeatureRow(icon: VxIcons.microphone, title: t.gallery.featureTitle, text: t.gallery.featureText),
                VxNumberedStep(number: 1, lead: t.gallery.stepLead, emphasis: t.gallery.stepEmphasis),
              ],
            ),
            const SizedBox(height: VxSpacing.large),
            VxTextField(label: t.gallery.fieldLabel, hint: Some(t.gallery.fieldHint), onBlue: true),
            const SizedBox(height: VxSpacing.medium),
            FilledButton(style: VxTheme.mintButton, onPressed: null, child: Text(t.gallery.mintAction)),
            VxLinkPrompt(prompt: t.gallery.prompt, action: t.gallery.textAction, onPressed: () {}, onBlue: true),
            const SizedBox(height: VxSpacing.small),
            Text(t.gallery.listening, style: VxTextStyles.chip.copyWith(color: VxColors.onBlue)),
            const SizedBox(height: VxSpacing.large),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: VxControlButton(icon: VxIcons.restart, label: t.gallery.restart, onPressed: () {}),
                ),
                Expanded(
                  flex: 2,
                  child: VxRecordButton(
                    icon: VxIcons.microphone,
                    label: t.gallery.hold,
                    pressed: false,
                    onHoldStart: () {},
                    onHoldEnd: () {},
                  ),
                ),
                Expanded(
                  child: VxControlButton(
                    icon: VxIcons.check,
                    label: t.gallery.finish,
                    onPressed: () {},
                    emphasized: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}
