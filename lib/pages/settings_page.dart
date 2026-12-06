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
                                      content: Text(
                                        l10n.clear_all_confirm,
                                      ),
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
                                leading: const Icon(Icons.settings_backup_restore),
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
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Slider(
                                      min: emoticonsTextSizeLowerLimit
                                          .toDouble(),
                                      max: emoticonsTextSizeUpperLimit
                                          .toDouble(),
                                      divisions:
                                          emoticonsTextSizeUpperLimit -
                                              emoticonsTextSizeLowerLimit,
                                      value: (settings.emoticonsTextSize ??
                                              emoticonsTextSizeLowerLimit)
                                          .toDouble()
                                          .clamp(
                                            emoticonsTextSizeLowerLimit
                                                .toDouble(),
                                            emoticonsTextSizeUpperLimit
                                                .toDouble(),
                                          ),
                                      label: settings.emoticonsTextSize
                                              ?.toString() ??
                                          l10n.default_owo,
                                      onChanged: (value) async {
                                        await context
                                            .read<GlobalSettingsCubit>()
                                            .changeEmoticonsFontSize(
                                              newSize: value.round(),
                                            );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              ListTile(
                                title: Text(l10n.emotipics_column_count),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(l10n.auto),
                                      value:
                                          settings.emotipicsColumnCount == null,
                                      onChanged: (useAuto) async {
                                        await context
                                            .read<GlobalSettingsCubit>()
                                            .changeEmotipicsColCount(
                                              colCount: useAuto
                                                  ? null
                                                  : emotipicsColCountLowerLimit,
                                            );
                                      },
                                    ),
                                    if (settings.emotipicsColumnCount != null)
                                      Slider(
                                        min: emotipicsColCountLowerLimit
                                            .toDouble(),
                                        max: emotipicsColCountUpperLimit
                                            .toDouble(),
                                        divisions:
                                            emotipicsColCountUpperLimit -
                                                emotipicsColCountLowerLimit,
                                        value: settings.emotipicsColumnCount!
                                            .toDouble()
                                            .clamp(
                                              emotipicsColCountLowerLimit
                                                  .toDouble(),
                                              emotipicsColCountUpperLimit
                                                  .toDouble(),
                                            ),
                                        label:
                                            settings.emotipicsColumnCount
                                                .toString(),
                                        onChanged: (value) async {
                                          await context
                                              .read<GlobalSettingsCubit>()
                                              .changeEmotipicsColCount(
                                                colCount: value.round(),
                                              );
                                        },
                                      ),
                                  ],
                                ),
                              ),
                              ListTile(
                                title: Text(l10n.fancy_text_size),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Slider(
                                      min: fancyTextSizeLowerLimit.toDouble(),
                                      max: fancyTextSizeUpperLimit.toDouble(),
                                      divisions: fancyTextSizeUpperLimit -
                                          fancyTextSizeLowerLimit,
                                      value: (settings.fancyTextSize ??
                                              fancyTextSizeLowerLimit)
                                          .toDouble()
                                          .clamp(
                                            fancyTextSizeLowerLimit.toDouble(),
                                            fancyTextSizeUpperLimit.toDouble(),
                                          ),
                                      label: settings.fancyTextSize
                                              ?.toString() ??
                                          l10n.default_owo,
                                      onChanged: (value) async {
                                        await context
                                            .read<GlobalSettingsCubit>()
                                            .changeFancyTextFontSize(
                                              newSize: value.round(),
                                            );
                                      },
                                    ),
                                  ],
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
                            const SizedBox(
                              height: 20,
                            ),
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
