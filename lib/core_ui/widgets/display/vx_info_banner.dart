import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxInfoBanner extends StatelessWidget {
  const VxInfoBanner({required this.message, this.onBlue = false, super.key});

  final String message;
  final bool onBlue;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: onBlue ? VxColors.blueSurface : VxColors.blueSoft,
      borderRadius: onBlue ? VxRadius.card : VxRadius.field,
      border: onBlue ? Border.all(color: VxColors.onBlueFaint.withValues(alpha: 0.5)) : null,
    ),
    child: Padding(
      padding: EdgeInsets.all(onBlue ? VxSpacing.medium : VxSpacing.fieldGap),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(VxIcons.info, size: onBlue ? 20 : 16, color: onBlue ? VxColors.mint : VxColors.blue),
          SizedBox(width: onBlue ? VxSpacing.fieldGap : VxSpacing.small),
          Expanded(
            child: Text(
              message,
              style: onBlue
                  ? VxTextStyles.detail.copyWith(color: VxColors.onBlue)
                  : VxTextStyles.caption.copyWith(color: VxColors.blue),
            ),
          ),
        ],
      ),
    ),
  );
}
