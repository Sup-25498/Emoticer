import 'package:emotic/core/entities/emoticon.dart';
import 'package:emotic/core/settings.dart';
import 'package:emotic/cubit/emoticons_listing_cubit.dart';
import 'package:emotic/pages/bottom_sheet_page_widgets/copyable_emoticon.dart';
import 'package:emotic/widgets_common/search_bar.dart';
import 'package:emotic/pages/bottom_sheet_page_widgets/update_emoticon_bottom_sheet.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmoticonsListingWrapped extends StatelessWidget {
  const EmoticonsListingWrapped({
    super.key,
    required this.allTags,
    required this.controller,
    required this.emoticonsToShow,
    required this.settings,
  });

  final List<String> allTags;
  final TextEditingController controller;
  final List<Emoticon> emoticonsToShow;
  final GlobalSettings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final emoticonListingViewId = "SingleChildScrollViewForEmoticons";
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GenericSearchBar(
            allTags: allTags,
            controller: controller,
            hintText: l10n.search_emoticons,
            onChange: (String text) {
              context.read<EmoticonsListingCubit>().searchEmoticons(
                    searchTerm: text,
                  );
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: emoticonsToShow.isEmpty
                ? Center(
                    child: Text(l10n.empty_emoticons),
                  )
                : SingleChildScrollView(
                    key: PageStorageKey(emoticonListingViewId),
                    restorationId: emoticonListingViewId,
                    child: Column(
                      children: [
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          spacing: 4.0,
                          runSpacing: 4.0,
                          children: emoticonsToShow.map(
                            (emoticon) {
                              return CopyableEmoticon(
                                emoticon: emoticon,
                                textSize: settings.emoticonsTextSize,
                                onLongPressed: (emoticon) async {
                                  final result = await showModalBottomSheet<TagClicked?>(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (context) {
                                      return UpdateEmoticonBottomSheet(
                                        newOrModifyEmoticon: NewOrModifyEmoticon
                                            .editExistingEmoticon(
                                          emoticon,
                                        ),
                                        allTags: allTags,
                                      );
                                    },
                                  );
                                  if (context.mounted && result != null) {
                                    controller.text = result.tag;
                                  }
                                },
                              );
                            },
                          ).toList(),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
