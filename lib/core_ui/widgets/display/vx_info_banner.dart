import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxInfoBanner extends StatelessWidget {
  const VxInfoBanner({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: VxColors.blueSoft, borderRadius: VxRadius.field),
    child: Padding(
      padding: const EdgeInsets.all(VxSpacing.fieldGap),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(VxIcons.info, size: 16, color: VxColors.blue),
          const SizedBox(width: VxSpacing.small),
          Expanded(
            child: Text(message, style: VxTextStyles.caption.copyWith(color: VxColors.blue)),
          ),
        ],
      ),
    ),
  );
}
