import 'package:emotic/core/app_theme.dart';
import 'package:emotic/core/constants.dart';
import 'package:emotic/core/init_setup.dart';
import 'package:emotic/core/settings.dart';
import 'package:emotic/cubit/settings_cubit.dart';
import 'package:emotic/pages/settings_page_widgets/export_selection_dialog.dart';
import 'package:emotic/pages/settings_page_widgets/list_tile_heading.dart';
import 'package:emotic/widgets_common/show_message.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:emotic/core/open_root_scaffold_drawer.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => SettingsCubit(
        emoticonsRepository: sl(),
        settingsRepository: sl(),
        imageRepository: sl(),
        globalProgressPipe: sl(),
        l10n: AppLocalizations.of(context)!,
      ),
      child: BlocBuilder<GlobalSettingsCubit, GlobalSettingsState>(
        builder: (context, globalSettingstate) {
          switch (globalSettingstate) {
            case GlobalSettingsLoaded(:final settings):
              return BlocConsumer<SettingsCubit, SettingsState>(
                listener: (context, state) async {
                  switch (state) {
                    case SettingsLoaded(:final snackBarMessage)
                        when snackBarMessage != null:
                      if (context.mounted) {
                        showSnackBar(context, text: snackBarMessage);
                      }
                    case SettingsLoaded(:final alertMessage)
                        when alertMessage != null:
                      if (context.mounted) {
                        showAlertDialog(
                          context,
                          title: l10n.error,
                          content: alertMessage,
                          onPressed: () {},
                        );
                      }
                    default:
                      break;
                  }
                },
                builder: (context, state) {
                  switch (state) {
                    case SettingsLoaded():
                      return SafeArea(
                        child: Scaffold(
                          appBar: AppBar(
                            title: Text(l10n.settings),
                            leading: DrawerButton(
                              onPressed: context.openRootScaffoldDrawer,
                            ),
                          ),
                          body: ListView(
                            children: [
                              ListTileHeading(
                                leading: const Icon(Icons.storage),
                                text: l10n.manage_data,
                              ),
                              ListTile(
                                title: Text(l10n.restore_all_emoticons),
                                onTap: () async {
                                  await context
                                      .read<SettingsCubit>()
                                      .loadEmoticonsFromAsset();
                                },
                              ),
                              ListTile(
                                title: Text(l10n.clear_all),
                                onTap: () async {
                                  final shouldClear = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text(l10n.confirm),
                                      content: Text(l10n.clear_all_confirm),
                                      actions: <Widget>[
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: Text(l10n.no),
                                        ),
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: Text(l10n.yes),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (shouldClear == true && context.mounted) {
                                    await context
                                        .read<SettingsCubit>()
                                        .clearAllData();
                                  }
                                },
                              ),
                              const Divider(),
                              ListTileHeading(
                                leading:
                                    const Icon(Icons.settings_backup_restore),
                                text: l10n.backup_restore,
                              ),
                              ListTile(
                                title: Text(l10n.import),
                                onTap: () async {
                                  showAlertDialog(
                                    context,
                                    title: l10n.import_warning,
                                    content: [
                                      l10n.import_warning_content_a,
                                      l10n.import_warning_content_b,
                                      l10n.import_warning_content_c,
                                    ].join('\n'),
                                    onPressed: () async {
                                      if (context.mounted) {
                                        await context
                                            .read<SettingsCubit>()
                                            .importData();
                                      }
                                      if (context.mounted) {
                                        await context
                                            .read<GlobalSettingsCubit>()
                                            .refreshSettings();
                                      }
                                    },
                                  );
                                },
                              ),
                              ListTile(
                                title: Text(l10n.export),
                                onTap: () async {
                                  final exportConfig =
                                      await exportConfirmationDialog(context);
                                  switch (exportConfig) {
                                    case null:
                                      break;
                                    default:
                                      await context
                                          .read<SettingsCubit>()
                                          .exportData(
                                            exportConfig: exportConfig,
                                          );
                                  }
                                },
                              ),
                              const Divider(),
                              ListTileHeading(
                                leading: const Icon(Icons.tune),
                                text: l10n.theme_ui,
                              ),
                              ListTile(
                                title: Text(l10n.theme_mode),
                                trailing: DropdownMenu(
                                  initialSelection: settings.emoticThemeMode,
                                  onSelected: (emoticThemeMode) async {
                                    await context
                                        .read<GlobalSettingsCubit>()
                                        .saveSettings(
                                          settings.copyWith(
                                            emoticThemeMode: emoticThemeMode,
                                          ),
                                        );
                                  },
                                  dropdownMenuEntries: [
                                    DropdownMenuEntry(
                                      value: EmoticThemeMode.system,
                                      label: l10n.system,
                                    ),
                                    DropdownMenuEntry(
                                      value: EmoticThemeMode.light,
                                      label: l10n.light,
                                    ),
                                    DropdownMenuEntry(
                                      value: EmoticThemeMode.dark,
                                      label: l10n.dark,
                                    ),
                                    DropdownMenuEntry(
                                      value: EmoticThemeMode.black,
                                      label: l10n.black,
                                    ),
                                  ],
                                ),
                              ),
                              ListTile(
                                title: Text(l10n.emoticon_text_size),
                                subtitle: _SettingsSlider(
                                  value: settings.emoticonsTextSize,
                                  min: emoticonsTextSizeLowerLimit,
                                  max: emoticonsTextSizeUpperLimit,
                                  resetLabel: l10n.default_owo,
                                  onSave: (value) => context
                                      .read<GlobalSettingsCubit>()
                                      .changeEmoticonsFontSize(
                                        newSize: value,
                                      ),
                                ),
                              ),
                              ListTile(
                                title: Text(l10n.emotipics_column_count),
                                subtitle: _SettingsSlider(
                                  value: settings.emotipicsColumnCount,
                                  min: emotipicsColCountLowerLimit,
                                  max: emotipicsColCountUpperLimit,
                                  resetLabel: l10n.auto,
                                  onSave: (value) => context
                                      .read<GlobalSettingsCubit>()
                                      .changeEmotipicsColCount(
                                        colCount: value,
                                      ),
                                ),
                              ),
                              ListTile(
                                title: Text(l10n.fancy_text_size),
                                subtitle: _SettingsSlider(
                                  value: settings.fancyTextSize,
                                  min: fancyTextSizeLowerLimit,
                                  max: fancyTextSizeUpperLimit,
                                  resetLabel: l10n.default_owo,
                                  onSave: (value) => context
                                      .read<GlobalSettingsCubit>()
                                      .changeFancyTextFontSize(
                                        newSize: value,
                                      ),
                                ),
                              ),
                              SwitchListTile(
                                title: Text(l10n.use_english),
                                value: settings.useEnglish,
                                onChanged: (useEnglish) async {
                                  await context
                                      .read<GlobalSettingsCubit>()
                                      .saveSettings(
                                        settings.copyWith(
                                          useEnglish: useEnglish,
                                        ),
                                      );
                                },
                              ),
                              SwitchListTile(
                                title: Text(l10n.rtl_mode),
                                value: settings.useRtl,
                                onChanged: (useRtl) async {
                                  await context
                                      .read<GlobalSettingsCubit>()
                                      .saveSettings(
                                        settings.copyWith(useRtl: useRtl),
                                      );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    case SettingsInitial():
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    case SettingsLoading(:final loadingMessage):
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 20),
                            Visibility(
                              visible: loadingMessage != null,
                              child: Text(loadingMessage ?? ''),
                            ),
                          ],
                        ),
                      );
                    case SettingsProgressBar(
                        :final currentProgress,
                        :final outOf,
                        :final message,
                      ):
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(message),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.5,
                            child: LinearProgressIndicator(
                              value: outOf == null
                                  ? null
                                  : currentProgress / outOf,
                            ),
                          ),
                        ],
                      );
                  }
                },
              );
            case GlobalSettingsInitial():
            case GlobalSettingsLoading():
              return const Center(
                child: CircularProgressIndicator(),
              );
          }
        },
      ),
    );
  }
}

class _SettingsSlider extends StatefulWidget {
  const _SettingsSlider({
    required this.value,
    required this.min,
    required this.max,
    required this.resetLabel,
    required this.onSave,
  });

  final int? value;
  final int min;
  final int max;
  final String resetLabel;
  final Future<void> Function(int?) onSave;

  @override
  State<_SettingsSlider> createState() => _SettingsSliderState();
}

class _SettingsSliderState extends State<_SettingsSlider> {
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = (widget.value ?? widget.min).toDouble();
  }

  @override
  void didUpdateWidget(covariant _SettingsSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _currentValue = (widget.value ?? widget.min).toDouble();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Slider(
            min: widget.min.toDouble(),
            max: widget.max.toDouble(),
            divisions: widget.max - widget.min,
            value: _currentValue.clamp(
              widget.min.toDouble(),
              widget.max.toDouble(),
            ),
            label: _currentValue.round().toString(),
            onChanged: (value) {
              setState(() {
                _currentValue = value;
              });
            },
            onChangeEnd: (value) async {
              await widget.onSave(value.round());
            },
          ),
        ),
        TextButton(
          onPressed: () async {
            await widget.onSave(null);
          },
          child: Text(widget.resetLabel),
        ),
      ],
    );
  }
}
