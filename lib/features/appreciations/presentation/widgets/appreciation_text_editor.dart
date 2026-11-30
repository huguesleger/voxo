import 'package:flutter/material.dart';
import 'package:voxo/core/i18n/translations.g.dart';
import 'package:voxo/core_ui/core_ui.dart';

class AppreciationTextEditor extends StatefulWidget {
  const AppreciationTextEditor({required this.text, required this.onChanged, super.key});

  final String text;
  final ValueChanged<String> onChanged;

  @override
  State<AppreciationTextEditor> createState() => _AppreciationTextEditorState();
}

class _AppreciationTextEditorState extends State<AppreciationTextEditor> {
  late final TextEditingController _controller = TextEditingController(text: widget.text);

  @override
  void didUpdateWidget(AppreciationTextEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.text != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.text,
        selection: TextSelection.collapsed(offset: widget.text.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    onChanged: widget.onChanged,
    minLines: 6,
    maxLines: null,
    keyboardType: TextInputType.multiline,
    textCapitalization: TextCapitalization.sentences,
    style: VxTextStyles.reading,
    decoration: InputDecoration(
      isCollapsed: true,
      filled: false,
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      contentPadding: EdgeInsets.zero,
      hintText: t.appreciations.hint,
      hintStyle: VxTextStyles.reading.copyWith(color: VxColors.placeholder),
    ),
  );
}
