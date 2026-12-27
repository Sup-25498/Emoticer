import 'package:emotic/core/init_setup.dart';
import 'package:emotic/core/routes.dart';
import 'package:emotic/core/settings.dart';
// bottom sheet widget imports
import 'package:emotic/pages/bottom_sheet_page_widgets/emoticons_listing_wrapped.dart';
import 'package:emotic/pages/bottom_sheet_page_widgets/image_grid_view.dart';
import 'package:emotic/pages/bottom_sheet_page_widgets/fancy_text_widget.dart';
// emoticon imports
import 'package:emotic/cubit/emoticons_listing_cubit.dart';
import 'package:emotic/cubit/emoticons_listing_state.dart';
// emotipic imports
import 'package:emotic/core/entities/image_cache_interface.dart';
import 'package:emotic/cubit/emotipics_cubit.dart';
import 'package:emotic/widgets_common/search_bar.dart';
// fancy text import (only 1)
import 'package:emotic/cubit/fancy_text_cubit.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const processTextChannel = MethodChannel('process_text');
var openFullApp = false;
var pendingText = '';

class BottomSheetPage extends StatefulWidget {
  final String mode;
  final String inputText;
  const BottomSheetPage({
    super.key,
    required this.mode,
    required this.inputText,
  });

  @override
  State<BottomSheetPage> createState() =>
      _BottomSheetPageState();
}

class _BottomSheetPageState extends State<BottomSheetPage> {
  final Map<Uri, Image> cachedImage = {};
  late final TextEditingController controller;
  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.mode == 'fancy' ? widget.inputText : '');
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // The Bottom Sheet, Shared..
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocBuilder<GlobalSettingsCubit, GlobalSettingsState>(
          builder: (context, state) {
            if (state is! GlobalSettingsLoaded) {
              return const Expanded(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return switch (widget.mode) {
              'fancy' => _buildFancyText(l10n, state.settings),
              'emotipic' => _buildEmotipics(l10n, state.settings),
              _ => _buildEmoticons(l10n, state.settings),
            };
          },
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                 icon: const Icon(Icons.close),
                 label: Text(l10n.cancel),
                 style: FilledButton.styleFrom(
                   backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
                   foregroundColor: Theme.of(context).colorScheme.error,
                ),
              ),
               const Spacer(),
               OutlinedButton.icon(
                 onPressed: () {
                   openFullApp = true;
                   if (widget.mode == 'fancy')
                     pendingText = controller.text;
                   processTextChannel.invokeMethod('openFullApp');
                   WidgetsBinding.instance.addPostFrameCallback(
                     (_) {
                       Navigator.of(context).pop();
                       Routes.router.go(
                         switch (widget.mode) {
                         'fancy' => Routes.fancyTextPage,
                         'emotipic' => Routes.emotipicsPage,
                         _ => Routes.emoticonsPage,
                       });
                     }
                   );
                 },
                 icon: const Icon(Icons.open_in_new),
                 label: Text(l10n.open),
              ),
            ],
          ),
        ),
      ],
    );
  }
  // No Redirecting to app update page & Editors
  // Emoticon part, if it's..
  Widget _buildEmoticons(AppLocalizations l10n, GlobalSettings settings) {
    return Expanded(
      child: BlocProvider(
        create: (_) => EmoticonsListingCubit(
          emoticonsRepository: sl(),
        )..loadEmoticons(),
        child: BlocBuilder<EmoticonsListingCubit, EmoticonsListingState>(
            builder: (context, state) {
              switch (state) {
                case EmoticonsListingInitial():
                case EmoticonsListingLoading():
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                case EmoticonsListingLoaded(
                    :final emoticonsToShow,
                    :final allTags
                ):
                  return EmoticonsListingWrapped(
                    allTags: allTags,
                    controller: controller,
                    emoticonsToShow: emoticonsToShow,
                    settings: settings,
                  );
              }
            },
        ),
      ),
    );
  }
  // Emotipic part, If it's..
  Widget _buildEmotipics(AppLocalizations l10n, GlobalSettings settings) {
    return Expanded(
      child: BlocProvider(
        create: (_) => EmotipicsListingCubit(
          imageRepository: sl(),
          l10n: l10n,
        ),
        child: BlocBuilder<EmotipicsListingCubit, EmotipicsListingState>(
          builder: (context, listingState) {
            switch (listingState) {
              case EmotipicsListingInitial():
              case EmotipicsListingLoading():
              return Center(
                child: CircularProgressIndicator(),
              );
              case EmotipicsListingError():
              return Center(
                child: Text(l10n.error_load_imgs),
              );
              case EmotipicsListingLoaded(:final allTags):
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    GenericSearchBar(
                      allTags: allTags,
                      controller: controller,
                      hintText:
                      l10n.search_emotipics,
                      onChange: (searchText) async {
                        if (context.mounted) {
                          await context.read<EmotipicsListingCubit>()
                                     .searchWithText(
                                       searchText: searchText,
                                     );
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    ImageGridView(
                      state: listingState,
                      emotipicsColCount: settings.emotipicsColumnCount,
                      onTagClick: (tag) {
                        controller.text = tag;
                      },
                      imageCacheInterface: ImageCacheInterface(
                        getCachedImage: (imageUri) {
                          return cachedImage[imageUri];
                        },
                        setCacheImage: (imageUri, image) {
                          cachedImage[imageUri] = image;
                        },
                        isImageCached: (imageUri) {
                          return cachedImage.containsKey(imageUri);
                        },
                      ),
                    ),
                  ],
                ),
              );
            }
          }
        ),
      ),
    );
  }
  // Fancy Text part, If it's..
  Widget _buildFancyText(AppLocalizations l10n, GlobalSettings settings) {
    return Expanded(
      child: BlocProvider(
        create: (_) => FancyTextCubit(
          fancyTextRepository: sl(),
        )..changeText(text: widget.inputText),
        child: Builder(
          builder: (innerContext) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (innerContext.mounted)
                innerContext.read<FancyTextCubit>()
                    .changeText(text: controller.text);
            });
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 3,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: l10n.fancy_input_text,
                      hintText: l10n.input_text_hint,
                      suffixIcon: IconButton(
                        onPressed: () {
                          controller.text = "";
                          innerContext
                          .read<FancyTextCubit>()
                          .changeText(text: "");
                        },
                        icon: Icon(Icons.close),
                      ),
                    ),
                    onChanged: (newText) {
                      innerContext
                      .read<FancyTextCubit>()
                      .changeText(text: newText);
                    },
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: BlocBuilder<FancyTextCubit, FancyTextState>(
                    builder: (context, state) {
                      switch (state) {
                        case FancyTextInitial():
                        case FancyTextLoading():
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        case FancyTextLoaded(
                            :final inputText,
                            :final textTransforms):
                          return ListView.builder(
                            shrinkWrap: true,
                            itemCount: textTransforms.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FancyTextWidget(
                                  fancyTextTransformer: textTransforms[index],
                                  inputText: inputText,
                                  textSize: settings.fancyTextSize,
                                  onNewApplyText: (text) {
                                    openFullApp = true;
                                    processTextChannel.invokeMethod('returnProcessedText', text);
                                    Navigator.of(context).pop();
                                  },
                                ),
                              );
                            },
                          );
                      }
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
