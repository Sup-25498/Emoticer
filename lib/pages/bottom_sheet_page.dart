import 'package:emotic/core/init_setup.dart';
import 'package:emotic/core/routes.dart';
import 'package:emotic/core/settings.dart';
// 3 emoticon imports
import 'package:emotic/cubit/emoticons_listing_cubit.dart';
import 'package:emotic/cubit/emoticons_listing_state.dart';
import 'package:emotic/pages/emoticons_page_widgets/emoticons_listing_wrapped.dart';
// 3 fancy text imports
import 'package:emotic/cubit/fancy_text_cubit.dart';
import 'package:emotic/cubit/fancy_text_state.dart';
import 'package:emotic/pages/fancy_text_page_widgets/fancy_text_widget.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

const processTextChannel = MethodChannel('process_text');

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
  late final TextEditingController controller;
  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.inputText);
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = switch (context.read<GlobalSettingsCubit>().state) {
      GlobalSettingsLoaded(:final settings) => settings,
      _ => null,
    };
    // Down Of bottom sheet, Shared..
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.mode == 'fancy')
          _buildFancyText(l10n, settings)
        else
          _buildEmoticons(l10n, settings),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              FilledButton.icon(
                onPressed: () => processTextChannel
                    .invokeMethod('returnProcessedText', ''),
                 icon: const Icon(Icons.close),
                 label: Text(l10n.cancel),
                 style: FilledButton.styleFrom(
                   backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
                   foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
               const Spacer(),
               OutlinedButton.icon(
                 onPressed: () {
                   Routes.router.go(widget.mode == 'fancy' ? Routes.fancyTextPage : Routes.emoticonsPage);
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
  // Emoticon part, if it's..
  // No Redirecting to App update page & Emoticon Editors
  Widget _buildEmoticons(AppLocalizations l10n, GlobalSettings? settings) {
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

  // Fancy Text part, If it's..
  Widget _buildFancyText(AppLocalizations l10n, GlobalSettings? settings) {
    return Expanded(
      child: BlocProvider(
        create: (_) => FancyTextCubit(
          fancyTextRepository: sl(),
          )..changeText(text: widget.inputText),
      child: Column(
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
                  context
                  .read<FancyTextCubit>()
                  .changeText(text: "");
                },
                icon: Icon(Icons.close),
              ),
            ),
            onChanged: (newText) {
              context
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
                            fancyTextTransformer:
                                textTransforms[index],
                            inputText: inputText,
                            textSize: settings!.fancyTextSize,
                          ),
                        );
                      },
                    );
                }
              },
            ),
          ),
        ],
      ),
     ),
    );
  }
}
