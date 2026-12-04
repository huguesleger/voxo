import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/export/domain/entities/export_format.dart';

const double _tileSize = 56;

class ExportFileBadge extends StatelessWidget {
  const ExportFileBadge({required this.format, super.key});

  final ExportFormat format;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: _tileSize + VxSpacing.small,
    height: _tileSize + VxSpacing.small,
    child: Stack(
      children: <Widget>[
        Container(
          width: _tileSize,
          height: _tileSize,
          decoration: const BoxDecoration(color: VxColors.mintSoft, borderRadius: VxRadius.tile),
          child: const Icon(VxIcons.spreadsheet, size: 26, color: VxColors.mintDeep),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: DecoratedBox(
            decoration: const BoxDecoration(color: VxColors.mintDeep, borderRadius: VxRadius.tag),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Text(
                format.extension.toUpperCase(),
                style: VxTextStyles.tag.copyWith(color: VxColors.onBlue),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
