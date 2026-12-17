import 'package:emotic/core/app_update_ops.dart';
import 'package:emotic/core/entities/status_entities.dart';
import 'package:emotic/core/export_config.dart';
import 'package:emotic/core/global_progress_pipe.dart';
import 'package:emotic/data/emoticons_repository.dart';
import 'package:emotic/data/image_repository.dart';
import 'package:emotic/data/settings_repository.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final EmoticonsRepository emoticonsRepository;
  final ImageRepository imageRepository;
  final SettingsRepository settingsRepository;
  final GlobalProgressPipe globalProgressPipe;
  final AppLocalizations _l10n;
  SettingsCubit({
    required this.settingsRepository,
    required this.emoticonsRepository,
    required this.imageRepository,
    required this.globalProgressPipe,
    required AppLocalizations l10n,
  }) : _l10n = l10n,
        super(SettingsInitial()) {
    emit(SettingsLoading());
    emit(SettingsLoaded());
  }

  void _safeEmit(SettingsState settingsState) {
    if (!isClosed) {
      emit(settingsState);
    }
  }

  Future<void> loadEmoticonsFromAsset() async {
    emit(SettingsLoading(loadingMessage: _l10n.restoring_emoticons));
    await loadEmoticonsFromSourceDB(
      filterVersion: null, // Force load all emoticons
      l10n: _l10n,
    );
    emit(SettingsLoaded(
      snackBarMessage: _l10n.restored_all_emoticons,
    ));
  }

  Future<void> clearAllData() async {
    emit(SettingsLoading(loadingMessage: _l10n.clearing_all_data));
    await emoticonsRepository.clearAllData();
    await imageRepository.clearAllData();
    emit(SettingsLoaded(snackBarMessage: _l10n.cleared_data));
  }

  Future<void> exportData({
    required ExportConfig exportConfig,
  }) async {
    emit(SettingsLoading(loadingMessage: _l10n.exporting));
    if (exportConfig.shouldExportEmoticons) {
      _subscribeToEmoticonProgress();
    }
    if (exportConfig.shouldExportEmotipics) {
      _subscribeToEmotipicsProgress();
    }
    final result = await settingsRepository.exportToFile(
      exportConfig: exportConfig,
      l10n: _l10n,
    );
    switch (result) {
      case Left(:final value):
        emit(SettingsLoaded(alertMessage: _l10n.error_exporting + localizedFailureMessage(value, _l10n)));
      case Right():
        emit(SettingsLoaded(snackBarMessage: _l10n.export_successful));
    }
  }

  Future<void> importData() async {
    emit(SettingsLoading(loadingMessage: _l10n.importing));
    _subscribeToEmoticonProgress();
    _subscribeToEmotipicsProgress();
    _subscribeToFileExtractionProgress();
    final result = await settingsRepository.importFromFile(
      l10n: _l10n,
    );
    switch (result) {
      case Left(:final value):
        emit(SettingsLoaded(alertMessage: _l10n.error_importing + localizedFailureMessage(value, _l10n)));
      case Right():
        emit(SettingsLoaded(snackBarMessage: _l10n.import_successful));
    }
  }

  void _subscribeToEmoticonProgress() async {
    globalProgressPipe.subscribeToProgress<EmoticonsProgressUpdate,
        EmoticonsProgressFinished>(
      onUpdate: (progressUpdate) {
        _safeEmit(
          SettingsProgressBar(
            currentProgress: progressUpdate.finishedEmoticons,
            outOf: progressUpdate.totalEmoticons,
            message: progressUpdate.message,
          ),
        );
      },
      onFinish: (progressFinish) {
        _safeEmit(
          SettingsLoading(),
        );
      },
    );
  }

  void _subscribeToEmotipicsProgress() async {
    globalProgressPipe.subscribeToProgress<EmotipicsProgressUpdate,
        EmotipicsProgressFinished>(
      onUpdate: (progressUpdate) {
        _safeEmit(
          SettingsProgressBar(
            currentProgress: progressUpdate.finishedEmotipics,
            outOf: progressUpdate.totalEmotipics,
            message: progressUpdate.message,
          ),
        );
      },
      onFinish: (progressFinish) {
        _safeEmit(
          SettingsLoading(),
        );
      },
    );
  }

  void _subscribeToFileExtractionProgress() async {
    globalProgressPipe.subscribeToProgress<FileExtractionProgressUpdate,
        FileExtractionProgressFinished>(
      onUpdate: (progressUpdate) {
        _safeEmit(
          SettingsProgressBar(
            currentProgress: progressUpdate.finishedFiles,
            outOf: progressUpdate.totalFiles,
            message: progressUpdate.message,
          ),
        );
      },
      onFinish: (progressFinish) {
        _safeEmit(
          SettingsLoading(),
        );
      },
    );
  }
}
