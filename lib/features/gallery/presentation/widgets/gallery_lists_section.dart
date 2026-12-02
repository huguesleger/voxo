import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/gallery/presentation/widgets/gallery_section.dart';

class GalleryListsSection extends StatelessWidget {
  const GalleryListsSection({super.key});

  @override
  Widget build(BuildContext context) => GallerySection(
    title: t.gallery.lists,
    children: <Widget>[
      VxHighlightCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(t.gallery.statLabel, style: VxTextStyles.caption.copyWith(color: VxColors.onBlueMuted)),
            const SizedBox(height: VxSpacing.small),
            const VxStatFigure(value: 47, total: 112),
            const SizedBox(height: VxSpacing.small),
            VxSelectChip(label: t.gallery.period, onPressed: () {}, onBlue: true),
            const SizedBox(height: VxSpacing.small),
            Row(
              children: <Widget>[
                const VxAvatar(initials: 'ED', onBlue: true),
                const SizedBox(width: VxSpacing.small),
                VxTag(label: t.gallery.draft, tone: VxTone.blue, onBlue: true),
              ],
            ),
            const SizedBox(height: VxSpacing.fieldGap),
            const VxProgressBar(value: 47 / 112, onBlue: true),
          ],
        ),
      ),
      Wrap(
        spacing: VxSpacing.small,
        children: <Widget>[
          VxFilterChip(label: t.gallery.filterAll, selected: true, onSelected: () {}),
          VxFilterChip(label: t.gallery.filterTodo, selected: false, onSelected: () {}),
          VxFilterChip(label: t.gallery.filterDone, selected: false, onSelected: () {}),
        ],
      ),
      VxSearchField(hint: t.gallery.search),
      VxSearchField(hint: t.gallery.search, floating: true),
      VxListCard(
        title: t.gallery.className,
        subtitle: Some(t.gallery.classProgress),
        leading: const Some(VxBadgeTile(label: '6e')),
        titleEnd: Some(VxTag(label: t.gallery.classDone, tone: VxTone.mint)),
        bottom: const Some(VxProgressBar(value: 1, tone: VxTone.mint)),
        onTap: Some(() {}),
      ),
      VxListCard(
        title: t.gallery.studentDone,
        subtitle: Some(t.gallery.studentDoneText),
        leading: const Some(VxAvatar(initials: 'IB')),
        trailing: const Some(VxCheckCircle()),
        onTap: Some(() {}),
      ),
      VxListCard(
        title: t.gallery.studentTodo,
        subtitle: Some(t.gallery.studentTodoText),
        leading: const Some(VxAvatar(initials: 'NF', tone: VxTone.blue)),
        subtitleLeading: const Some(VxStatusDot(tone: VxTone.neutral)),
        trailing: Some(VxRoundIconButton(icon: VxIcons.microphone, onPressed: () {}, style: VxRoundIconStyle.soft)),
        onTap: Some(() {}),
      ),
      VxActionCard(
        icon: VxIcons.signOut,
        title: t.gallery.actionTitle,
        subtitle: t.gallery.actionDetail,
        onPressed: () {},
      ),
      VxActionCard(
        icon: VxIcons.delete,
        title: t.gallery.dangerTextAction,
        subtitle: t.gallery.actionDetail,
        danger: true,
        onPressed: () {},
      ),
      Wrap(
        spacing: VxSpacing.small,
        children: <Widget>[
          VxTag(label: t.gallery.inProgress, tone: VxTone.blue),
          VxTag(label: t.gallery.notStarted, tone: VxTone.neutral),
          VxTag(label: t.gallery.draft, tone: VxTone.blue),
          VxTag(label: t.gallery.count, tone: VxTone.mint),
        ],
      ),
    ],
  );
}
