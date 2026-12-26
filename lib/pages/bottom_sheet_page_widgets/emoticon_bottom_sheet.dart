import 'package:emotic/core/entities/emoticon.dart';
import 'package:emotic/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class TagClicked {
  final String tag;
  final NewOrModifyEmoticon newOrModifyEmoticon;
  const TagClicked({
    required this.newOrModifyEmoticon,
    required this.tag,
  });
}

class UpdateEmoticonBottomSheet extends StatefulWidget {
  const UpdateEmoticonBottomSheet({
    super.key,
    required this.allTags,
    required this.newOrModifyEmoticon,
  });
  final NewOrModifyEmoticon newOrModifyEmoticon;
  final List<String> allTags;

  @override
  State<UpdateEmoticonBottomSheet> createState() =>
      _UpdateEmoticonBottomSheetState();
}

class _UpdateEmoticonBottomSheetState extends State<UpdateEmoticonBottomSheet>
    with SingleTickerProviderStateMixin {
  late final TextEditingController emoticonTextController;
  late final AnimationController animationController;
  Map<String, bool> tagsSelection = {};
  @override
  void initState() {
    super.initState();
    emoticonTextController = TextEditingController(
      text: widget.newOrModifyEmoticon.text,
    );
    animationController = AnimationController(vsync: this);
    tagsSelection = Map.fromEntries(
      widget.allTags.map(
        (tag) => MapEntry(
          tag,
          widget.newOrModifyEmoticon.emoticonTags.contains(tag),
        ),
      ),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    emoticonTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final isSmallScreen = screenHeight < 640;
    return BottomSheet(
      animationController: animationController,
      showDragHandle: true,
      enableDrag: false,
      constraints: BoxConstraints.expand(
        height: isSmallScreen ? screenHeight : screenHeight * 0.65,
      ),
      onClosing: () {},
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(l10n.emoticon),
              SizedBox(
                height: isSmallScreen ? 10 : 20,
              ),
              TextField(
                readOnly: true,
                controller: emoticonTextController,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text(l10n.emoticon),
                ),
              ),
              SizedBox(
                height: isSmallScreen ? 15 : 30,
              ),
              Text(l10n.tags),
              const SizedBox(
                height: 10,
              ),
              TagsSelection(
                isSmallScreen: isSmallScreen,
                tagsSelection: tagsSelection,
                onSelect: (tag, selected) async {
                    Navigator.pop<TagClicked>(
                      context,
                      TagClicked(
                        newOrModifyEmoticon: widget.newOrModifyEmoticon,
                        tag: tag,
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class TagsSelection extends StatefulWidget {
  final bool isSmallScreen;
  final Map<String, bool> tagsSelection;
  final void Function(String tag, bool selected) onSelect;
  const TagsSelection({
    super.key,
    required this.isSmallScreen,
    required this.tagsSelection,
    required this.onSelect,
  });

  @override
  State<TagsSelection> createState() => _TagsSelectionState();
}

class _TagsSelectionState extends State<TagsSelection> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: widget.isSmallScreen ? 6 : 4,
      child: SingleChildScrollView(
        child: Wrap(
          spacing: 5.0,
          runSpacing: 5.0,
          children: widget.tagsSelection.keys
              .map(
                (tag) => FilterChip(
                  label: Text(tag),
                  selected: widget.tagsSelection[tag] ?? false,
                  onSelected: (selected) => widget.onSelect(tag, selected),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}