import 'package:emotic/core/export_config.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

Future<ExportConfig?> exportConfirmationDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showAdaptiveDialog<ExportConfig?>(
    context: context,
    builder: (context) {
      return SimpleDialog(
        title: Text(l10n.export_options),
        contentPadding: const EdgeInsets.all(16.0),
        children: [
          const SizedBox(
            height: 20,
          ),
          ExportConfigWidget(),
        ],
      );
    },
  );
}

class ExportConfigWidget extends StatefulWidget {
  const ExportConfigWidget({
    super.key,
  });

  @override
  State<ExportConfigWidget> createState() => _ExportConfigWidgetState();
}

class _ExportConfigWidgetState extends State<ExportConfigWidget> {
  bool shouldExportEmoticons = true;
  bool shouldExportEmotipics = true;
  bool shouldExportSettings = true;
  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
    final l10n = AppLocalizations.of(context)!;
      return Column(
        children: [
          SwitchListTile(
            title: Text(l10n.export_emoticons),
            value: shouldExportEmoticons,
            onChanged: (value) {
              setState(() {
                shouldExportEmoticons = value;
              });
            },
          ),
          SwitchListTile(
            title: Text(l10n.export_emotipics),
            value: shouldExportEmotipics,
            onChanged: (value) {
              setState(() {
                shouldExportEmotipics = value;
              });
            },
          ),
          SwitchListTile(
            title: Text(l10n.export_settings),
            value: shouldExportSettings,
            onChanged: (value) {
              setState(() {
                shouldExportSettings = value;
              });
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context, null);
                },
                child: Text(l10n.cancel),
              ),
              const SizedBox(
                width: 10,
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                    ExportConfig(
                      shouldExportSettings: shouldExportSettings,
                      shouldExportEmoticons: shouldExportEmoticons,
                      shouldExportEmotipics: shouldExportEmotipics,
                    ),
                  );
                },
                child: Text(l10n.ok),
              ),
            ],
          ),
        ],
      );
    });
  }
}
