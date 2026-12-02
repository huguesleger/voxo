import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';

class GalleryExportSection extends StatelessWidget {
  const GalleryExportSection({super.key});

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.export,
    children: <Widget>[
      Row(
        children: <Widget>[
          Expanded(
            child: VxOptionCard(
              title: t.gallery.className,
              subtitle: Some(t.gallery.classProgress),
              selected: true,
              onSelected: () {},
            ),
          ),
          const SizedBox(width: VxSpacing.small),
          Expanded(
            child: VxOptionCard(
              title: t.gallery.excel,
              subtitle: Some(t.gallery.excelExtension),
              icon: const Some(VxIcons.spreadsheet),
              selected: false,
              onSelected: () {},
            ),
          ),
        ],
      ),
      VxInfoBanner(message: t.gallery.missing),
      VxStepTitle(number: 3, title: t.gallery.preview, trailing: Some(t.gallery.emptyCount)),
      VxSegmentedChoice(
        segments: <VxSegment>[
          (icon: VxIcons.spreadsheet, label: t.gallery.excel, detail: t.gallery.excelExtension),
          (icon: VxIcons.spreadsheet, label: t.gallery.libreOffice, detail: t.gallery.libreOfficeExtension),
        ],
        selectedIndex: 0,
        onSelected: (_) {},
      ),
      VxPreviewTable(
        headers: <String>[t.gallery.lastName, t.gallery.firstName, t.gallery.appreciation],
        flexes: const <int>[2, 2, 5],
        emptyLabel: t.gallery.emptyCell,
        rows: <List<String>>[
          <String>['BENALI', 'Inès', t.gallery.studentDoneText],
          <String>['MARTIN', 'Léa', ''],
        ],
      ),
      VxTextField(label: t.gallery.fieldLabel, hint: Some(t.gallery.fieldHint)),
      VxFormCard(
        child: VxTextField(label: t.gallery.fieldLabel, hint: Some(t.gallery.fieldHint)),
      ),
    ],
  );
}
