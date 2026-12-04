import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxBandPage extends StatelessWidget {
  const VxBandPage({
    required this.header,
    required this.child,
    this.topBar = const None(),
    this.overlap = const None(),
    this.footer = const None(),
    super.key,
  });

  final Widget header;
  final Widget child;
  final Option<Widget> topBar;
  final Option<Widget> overlap;
  final Option<Widget> footer;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      backgroundColor: VxColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ...topBar.match(
            () => const <Widget>[],
            (Widget bar) => <Widget>[
              ColoredBox(
                color: VxColors.blue,
                child: SafeArea(
                  bottom: false,
                  child: VxContentWidth(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        VxSpacing.pageGutter,
                        VxSpacing.pageGutter,
                        VxSpacing.pageGutter,
                        0,
                      ),
                      child: bar,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: MediaQuery.removePadding(
              context: context,
              removeTop: topBar.isSome(),
              child: Stack(
                children: <Widget>[
                  SingleChildScrollView(
                    padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + VxSpacing.pageGutter),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        ColoredBox(
                          color: VxColors.blue,
                          child: SafeArea(
                            bottom: false,
                            child: VxContentWidth(
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                  VxSpacing.pageGutter,
                                  topBar.match(() => VxSpacing.pageGutter, (_) => VxSpacing.large),
                                  VxSpacing.pageGutter,
                                  VxSpacing.large + overlap.match(() => 0, (_) => VxSpacing.bandOverlap),
                                ),
                                child: header,
                              ),
                            ),
                          ),
                        ),
                        VxContentWidth(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: VxSpacing.pageGutter),
                            child: overlap.match(
                              () => Padding(
                                padding: const EdgeInsets.only(top: VxSpacing.large),
                                child: child,
                              ),
                              (Widget overlap) => Transform.translate(
                                offset: const Offset(0, -VxSpacing.bandOverlap),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: <Widget>[
                                    overlap,
                                    const SizedBox(height: VxSpacing.large),
                                    child,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: topBar.match(() => MediaQuery.paddingOf(context).top, (_) => 0),
                    child: const ColoredBox(color: VxColors.blue),
                  ),
                ],
              ),
            ),
          ),
        ],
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
          .toNullable(),
    ),
  );
}
