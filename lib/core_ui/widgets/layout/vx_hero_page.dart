import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:voxo/core_ui/core_ui.dart';

class VxHeroPage extends StatelessWidget {
  const VxHeroPage({required this.child, this.footer = const None(), super.key});

  final Widget child;
  final Option<Widget> footer;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      backgroundColor: VxColors.blue,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: VxSpacing.contentWidth),
            child: Padding(padding: const EdgeInsets.all(VxSpacing.pageGutter), child: child),
          ),
        ),
      ),
      bottomNavigationBar: footer.match(
        () => null,
        (Widget footer) => SafeArea(
          minimum: const EdgeInsets.fromLTRB(
            VxSpacing.pageGutter,
            VxSpacing.small,
            VxSpacing.pageGutter,
            VxSpacing.medium,
          ),
          child: footer,
        ),
      ),
    ),
  );
}
