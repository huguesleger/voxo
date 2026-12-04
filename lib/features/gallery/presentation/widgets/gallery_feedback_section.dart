import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';

class GalleryFeedbackSection extends StatelessWidget {
  const GalleryFeedbackSection({super.key});

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.feedback,
    children: <Widget>[
      VxMessageView(
        title: Some(t.gallery.emptyTitle),
        message: t.gallery.emptyMessage,
        icon: const Some(VxIcons.classes),
        action: Some(VxMessageAction(label: t.gallery.emptyAction, onPressed: () {})),
      ),
      VxEmptyState(
        illustration: Assets.illustrations.classesEmpty,
        title: t.gallery.emptyTitle,
        message: t.gallery.emptyMessage,
        action: Some(FilledButton(onPressed: () {}, child: Text(t.gallery.emptyAction))),
      ),
      OutlinedButton(
        onPressed: () => VxConfirmSheet.ask(
          context,
          title: t.gallery.confirmTitle,
          message: t.gallery.confirmMessage,
          confirmLabel: t.gallery.confirmAction,
          cancelLabel: t.gallery.confirmCancel,
        ),
        child: Text(t.gallery.confirmAction),
      ),
      OutlinedButton(
        onPressed: () => VxToast.show(
          context,
          title: t.gallery.toastTitle,
          icon: VxIcons.check,
          subtitle: Some(t.gallery.toastDetail),
        ),
        child: Text(t.gallery.toastTitle),
      ),
      OutlinedButton(
        onPressed: () => VxToast.show(
          context,
          title: t.gallery.toastFailed,
          icon: VxIcons.alert,
          tone: VxTone.alert,
          subtitle: Some(t.gallery.toastFailedDetail),
          action: Some(VxToastAction(label: t.gallery.toastRetry, onPressed: () {})),
        ),
        child: Text(t.gallery.toastFailed),
      ),
      const SizedBox(height: VxSpacing.tapTarget, child: VxLoader()),
      VxSkeletonizer(
        child: VxListCard(
          title: t.gallery.studentDone,
          subtitle: Some(t.gallery.studentDoneText),
          leading: const Some(VxAvatar(initials: 'IB')),
        ),
      ),
      DecoratedBox(
        decoration: const BoxDecoration(color: VxColors.blue, borderRadius: VxRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(VxSpacing.medium),
          child: VxSkeletonizer(
            onBlue: true,
            child: Text(t.gallery.studentDone, style: VxTextStyles.display),
          ),
        ),
      ),
    ],
  );
}
