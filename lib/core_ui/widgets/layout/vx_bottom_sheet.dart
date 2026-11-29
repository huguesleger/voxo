import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxBottomSheet extends StatelessWidget {
  const VxBottomSheet({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  static Future<T?> show<T>(BuildContext context, {required WidgetBuilder builder}) => showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: VxColors.surface,
    shape: const RoundedRectangleBorder(borderRadius: VxRadius.sheet),
    builder: builder,
  );

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
    child: Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(VxSpacing.large, 0, VxSpacing.large, VxSpacing.medium),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Semantics(header: true, child: Text(title, style: VxTextStyles.title)),
              const SizedBox(height: VxSpacing.large),
              Flexible(child: child),
            ],
          ),
        ),
      ),
    ),
  );
}
