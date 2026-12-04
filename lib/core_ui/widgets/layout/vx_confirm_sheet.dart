import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxConfirmSheet extends StatelessWidget {
  const VxConfirmSheet({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    super.key,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;

  static Future<bool> ask(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required String cancelLabel,
  }) => VxBottomSheet.show<bool>(
    context,
    builder: (_) =>
        VxConfirmSheet(title: title, message: message, confirmLabel: confirmLabel, cancelLabel: cancelLabel),
  ).then((bool? confirmed) => confirmed ?? false);

  @override
  Widget build(BuildContext context) => VxBottomSheet(
    title: title,
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(message, style: VxTextStyles.body),
          const SizedBox(height: VxSpacing.large),
          FilledButton.icon(
            style: VxTheme.dangerButton,
            onPressed: () => Navigator.of(context).pop<bool>(true),
            icon: const Icon(VxIcons.delete, size: 18),
            label: Text(confirmLabel),
          ),
          const SizedBox(height: VxSpacing.small),
          TextButton(onPressed: () => Navigator.of(context).pop<bool>(false), child: Text(cancelLabel)),
        ],
      ),
    ),
  );
}
