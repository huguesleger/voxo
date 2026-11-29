import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core_ui/core_ui.dart';

class WelcomeBrand extends StatelessWidget {
  const WelcomeBrand({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: GestureDetector(
      onLongPress: kDebugMode ? () => const GalleryPageRoute().push<void>(context) : null,
      child: const VxLogo(height: 44, variant: VxLogoVariant.white),
    ),
  );
}
