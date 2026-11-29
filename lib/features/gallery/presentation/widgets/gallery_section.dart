import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class GallerySection extends StatelessWidget {
  const GallerySection({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: VxSpacing.extraLarge),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VxSectionTitle(title: title),
        for (final Widget child in children)
          Padding(
            padding: const EdgeInsets.only(bottom: VxSpacing.small),
            child: child,
          ),
      ],
    ),
  );
}
