import 'package:emotic/core/entities/fancy_text_transform.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FancyTextWidget extends StatefulWidget {
  const FancyTextWidget({
    super.key,
    required this.fancyTextTransformer,
    required this.inputText,
    this.textSize,
    required this.onNewApplyText,
  });

  final FancyTextTransform fancyTextTransformer;
  final String inputText;
  final int? textSize;
  final void Function(String text) onNewApplyText;

  @override
  State<FancyTextWidget> createState() => _FancyTextWidgetState();
}

class _FancyTextWidgetState extends State<FancyTextWidget> {
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      minLines: 1,
      maxLines: 3,
      controller: _textEditingController
        ..text = widget.fancyTextTransformer.getTransformedText(
          text: widget.inputText.isEmpty
              ? "Never gonna give you up"
              : widget.inputText,
        ),
      decoration: InputDecoration(
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => widget.onNewApplyText(_textEditingController.text),
              icon: const Icon(Icons.check),
            ),
            IconButton(
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(
                  text: _textEditingController.text,
                ),
              );
              if (context.mounted) {
                Fluttertoast.showToast(
                  msg: l10n.copied_text,
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.CENTER,
                );
              }
            },
            icon: Icon(Icons.copy),
            ),
          ],
        ),
        labelText: _fancyStyle(widget.fancyTextTransformer.textTransformerName, l10n),
        border: OutlineInputBorder(),
      ),
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontSize: widget.textSize?.toDouble(),
          ),
      readOnly: true,
    );
  }
  String _fancyStyle(String key, AppLocalizations l10n) {
    return switch (key) {
      'fancyText_Uppercase' => l10n.fancyText_Uppercase,
      'fancyText_Lowercase' => l10n.fancyText_Lowercase,
      'fancyText_Alternativecase' => l10n.fancyText_Alternativecase,
      'fancyText_Strikethrough' => l10n.fancyText_Strikethrough,
      'fancyText_Slashthrough' => l10n.fancyText_Slashthrough,
      'fancyText_Underline' => l10n.fancyText_Underline,
      'fancyText_DoubleUnderline' => l10n.fancyText_DoubleUnderline,
      'fancyText_Overline' => l10n.fancyText_Overline,
      'fancyText_UpsideDown' => l10n.fancyText_UpsideDown,
      'fancyText_Cursed' => l10n.fancyText_Cursed,
      'fancyText_Superscript' => l10n.fancyText_Superscript,
      'fancyText_SmallCaps' => l10n.fancyText_SmallCaps,
      'fancyText_Monospace' => l10n.fancyText_Monospace,
      'fancyText_Vaporwave' => l10n.fancyText_Vaporwave,
      'fancyText_Cursive' => l10n.fancyText_Cursive,
      'fancyText_BoldCursive' => l10n.fancyText_BoldCursive,
      'fancyText_Fraktur' => l10n.fancyText_Fraktur,
      'fancyText_BoldFraktur' => l10n.fancyText_BoldFraktur,
      'fancyText_ItalicSerif' => l10n.fancyText_ItalicSerif,
      'fancyText_BoldItalicSerif' => l10n.fancyText_BoldItalicSerif,
      'fancyText_BoldSerif' => l10n.fancyText_BoldSerif,
      'fancyText_Sans' => l10n.fancyText_Sans,
      'fancyText_ItalicSans' => l10n.fancyText_ItalicSans,
      'fancyText_OutlinedCircle' => l10n.fancyText_OutlinedCircle,
      'fancyText_FilledCircle' => l10n.fancyText_FilledCircle,
      'fancyText_BlackboardBold' => l10n.fancyText_BlackboardBold,
      'fancyText_ItalicBold' => l10n.fancyText_ItalicBold,
      'fancyText_Bold' => l10n.fancyText_Bold,
      'fancyText_OutlinedSquared' => l10n.fancyText_OutlinedSquared,
      'fancyText_FilledSquared' => l10n.fancyText_FilledSquared,
      'fancyText_Parenthesized' => l10n.fancyText_Parenthesized,
      _ => key,
    };
  }
}