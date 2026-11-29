import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxPage extends StatelessWidget {
  const VxPage({required this.child, this.footer = const None(), this.navigation = const None(), super.key});

  final Widget child;
  final Option<Widget> footer;
  final Option<Widget> navigation;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      backgroundColor: VxColors.background,
      body: SafeArea(
        bottom: navigation.isNone(),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: VxSpacing.contentWidth),
            child: SingleChildScrollView(padding: const EdgeInsets.all(VxSpacing.pageGutter), child: child),
          ),
        ),
      ),
      bottomNavigationBar: footer
          .map<Widget>(
            (Widget footer) => SafeArea(
              minimum: const EdgeInsets.fromLTRB(
                VxSpacing.pageGutter,
                VxSpacing.small,
                VxSpacing.pageGutter,
                VxSpacing.medium,
              ),
              child: footer,
            ),
          )
          .alt(() => navigation)
          .toNullable(),
    ),
  );
}
